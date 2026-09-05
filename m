From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prl-tools: 26.4.2-57518 -> 27.0.1-58670
Date: Sat, 05 Sep 2026 20:50:11 +0000
Message-ID: <560256.rc3942018125@nixpkgs.nixlore.dev>
In-Reply-To: <560256.patch.71a4e2e9bcc3@nixpkgs.nixlore.dev>
References: <560256@nixpkgs.nixlore.dev> <560256.patch.71a4e2e9bcc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560256#discussion_r3942018125
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prl-tools/package.nix b/pkgs/by-name/pr/prl-tools/package.nix
> @@ -38,50 +35,39 @@ let
> [...]
> +  version = "27.0.1-58670";
>  
>    # We download the full distribution to extract prl-tools-lin.iso from
>    # => ${dmg}/Parallels\ Desktop.app/Contents/Resources/Tools/prl-tools-lin.iso
>    src = fetchurl {
>      url = "https://download.parallels.com/desktop/v${lib.versions.major finalAttrs.version}/${finalAttrs.version}/ParallelsDesktop-${finalAttrs.version}.dmg";
> -    hash = "sha256-8ypP8r9dUiOSqdKMEzsMdo3Qm3V2NPM/MBx8sh0kOx8=";
> +    hash = "sha256-Qkul+hZh0J7g8+D+T7RLmfrtK2i90+wlsrfm5tNaYug=";

I think I've got a hash mismatch here?

```
error: hash mismatch in fixed-output derivation '/nix/store/yw7pfiy15yxkw8kyh430awy39lf2n7kn-ParallelsDesktop-27.0.1-58670.dmg.drv':
         specified: sha256-Qkul+hZh0J7g8+D+T7RLmfrtK2i90+wlsrfm5tNaYug=
            got:    sha256-ZchIQQ/FyzLmcL2ust1YAqlSsRZWJmDO3t3Ywxo39P0=
```
