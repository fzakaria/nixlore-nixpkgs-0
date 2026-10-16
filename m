From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorcraft: init at 0.17.0
Date: Fri, 16 Oct 2026 07:09:25 +0000
Message-ID: <571429.rc4291834017@nixpkgs.nixlore.dev>
In-Reply-To: <571429.patch.cfb72dfe9ec0@nixpkgs.nixlore.dev>
References: <571429@nixpkgs.nixlore.dev> <571429.patch.cfb72dfe9ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571429#discussion_r4291834017
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vectorcraft/package.nix b/pkgs/by-name/ve/vectorcraft/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "storytold";
> +    repo = "vectorcraft";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-2hBWnpy4ugegIJweyydp7E9HKQ+u+LtbFvGnbAtgFAI=";
> +  };
> +
> +  cargoHash = "sha256-mCTuARKTk/8Dhiefool5VAUlYEM+tSu4tkUTnmlKaLY=";

Hash is not correct or not fixed output.

```
error: hash mismatch in fixed-output derivation '/nix/store/4mc2faw26p0fk2nw4pbspjhvvw77rmvg-vectorcraft-0.8.0-vendor-staging.drv':
         specified: sha256-mCTuARKTk/8Dhiefool5VAUlYEM+tSu4tkUTnmlKaLY=
            got:    sha256-Mn93CET6gzewAxGE0kxREY/g78RomCukF6Jxwz5q/90=
error: build of resolved derivation '/nix/store/4mc2faw26p0fk2nw4pbspjhvvw77rmvg-vectorcraft-0.8.0-vendor-staging.drv' failed
error: Cannot build '/nix/store/5mx2ybf91l30g3hdwd4b0dxwsfbmhf4v-vectorcraft-0.8.0-vendor.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3j9rfj2iwlc1palsq0299w15yk22ywg9-vectorcraft-0.8.0-vendor
error: Cannot build '/nix/store/z6d5qn252izjjdr282shhadq5jzzkh1a-vectorcraft-0.8.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rjrni5qkykbdcak1687zvs2981wsj1v1-vectorcraft-0.8.0
[7 built (6 failed), 3 copied (227.3 KiB), 77.3 KiB DL]
```
