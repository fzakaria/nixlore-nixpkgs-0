From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plus-jakarta-sans: init at 2.7.1
Date: Sun, 10 Aug 2025 10:29:43 +0000
Message-ID: <432478.rc2265220360@nixpkgs.nixlore.dev>
In-Reply-To: <432478.patch.4cf97d64a179@nixpkgs.nixlore.dev>
References: <432478@nixpkgs.nixlore.dev> <432478.patch.4cf97d64a179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432478#discussion_r2265220360
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plus-jakarta-sans/package.nix b/pkgs/by-name/pl/plus-jakarta-sans/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  fetchzip,
> +}:
> +stdenvNoCC.mkDerivation rec {
> +  pname = "plus-jakarta-sans";
> +  version = "2.7.1";
> +
> +  src = fetchzip {
> +    url = "https://github.com/tokotype/PlusJakartaSans/releases/download/${version}/PlusJakartaSans-${version}.zip";

```suggestion
    url = "https://github.com/tokotype/PlusJakartaSans/releases/download/${finalAttrs.version}/PlusJakartaSans-${finalAttrs.version}.zip";
```
