From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kap: init at 3.6.0
Date: Sat, 25 Oct 2025 08:26:26 +0000
Message-ID: <454431.rc2462663544@nixpkgs.nixlore.dev>
In-Reply-To: <454431.patch.e5ac18437d64@nixpkgs.nixlore.dev>
References: <454431@nixpkgs.nixlore.dev> <454431.patch.e5ac18437d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454431#discussion_r2462663544
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kap/package.nix b/pkgs/by-name/ka/kap/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "kap";
> +  version = "3.6.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/wulkano/Kap/releases/download/v${finalAttrs.version}/Kap-${finalAttrs.version}-${system.suffix}.dmg";
> +    inherit (system) sha256;

```suggestion
    inherit (system) hash;
```
