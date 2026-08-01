From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pure-magic-rs: 0.3.3 -> 0.4.3
Date: Sat, 01 Aug 2026 11:03:26 +0000
Message-ID: <547939.rc3695481257@nixpkgs.nixlore.dev>
In-Reply-To: <547939.rc3695467738@nixpkgs.nixlore.dev>
References: <547939@nixpkgs.nixlore.dev> <547939.rc3695467738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547939#discussion_r3695481257
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pure-magic-rs/default.nix b/pkgs/development/python-modules/pure-magic-rs/default.nix
> @@ -39,6 +42,5 @@ buildPythonPackage (finalAttrs: {
>      homepage = "https://github.com/qjerome/magic-rs";
>      license = lib.licenses.gpl3Only;
>      maintainers = with lib.maintainers; [ fab ];
> -    mainProgram = "pure-magic-rs";

Turns out there is no binary shipped by this package:
``` 
❯ ls -l /nix/store/mc5g93wba19gbncgck1v1yb2zm3glh8z-python3.14-pure-magic-rs-0.4.3
dr-xr-xr-x - root  1 Jan  1970 lib
dr-xr-xr-x - root  1 Jan  1970 nix-support
```
