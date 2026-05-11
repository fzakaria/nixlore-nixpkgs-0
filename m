From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gpu-screen-recorder: add overlayUI option with UI package
Date: Mon, 11 May 2026 21:27:47 +0000
Message-ID: <519117.rc3222255084@nixpkgs.nixlore.dev>
In-Reply-To: <519117.rc3221964821@nixpkgs.nixlore.dev>
References: <519117@nixpkgs.nixlore.dev> <519117.rc3221964821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519117#discussion_r3222255084
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
> @@ -10,11 +10,18 @@ let
> [...]
>  {
>    options = {
>      programs.gpu-screen-recorder = {
>        package = lib.mkPackageOption pkgs "gpu-screen-recorder" { };
> +      uiPackage = lib.mkPackageOption pkgs "gpu-screen-recorder-ui" { };
> +      notifPackage = lib.mkPackageOption pkgs "gpu-screen-recorder-notification" { };
>  
>        enable = lib.mkOption {

It was more an observation than a suggestion. I don't think it's necessary to change in this PR, but I'd imagine at some point it will be changed with a treewide PR.
