From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] major updates 2026-08-18
Date: Tue, 20 Oct 2026 22:10:57 +0000
Message-ID: <554025.rc4330878773@nixpkgs.nixlore.dev>
In-Reply-To: <554025.r5592432056@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev> <554025.r5592432056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025#discussion_r4330878773
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glean-parser/default.nix b/pkgs/development/python-modules/glean-parser/default.nix
> @@ -15,13 +15,13 @@
>  
>  buildPythonPackage rec {
>    pname = "glean-parser";
> -  version = "20.0.1";
> +  version = "20.2.0";

This failed to build.

https://hydra.nixos.org/job/nixpkgs/unstable/python314Packages.glean-parser.x86_64-linux
https://hydra.nixos.org/build/349569179/log

- mozilla/glean_parser#872
- #576586
