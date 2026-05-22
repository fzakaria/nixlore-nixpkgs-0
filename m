From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiesel: init at 0.2.0
Date: Fri, 22 May 2026 21:19:42 +0000
Message-ID: <521655.rc3291264841@nixpkgs.nixlore.dev>
In-Reply-To: <521655.patch.98817ee929bd@nixpkgs.nixlore.dev>
References: <521655@nixpkgs.nixlore.dev> <521655.patch.98817ee929bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521655#discussion_r3291264841
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiesel/package.nix b/pkgs/by-name/ki/kiesel/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "kiesel";
> +  version = "0.2.0";
> +
> +  src = fetchFromCodeberg {
> +    owner = "kiesel-js";
> +    repo = "kiesel";
> +    rev = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
