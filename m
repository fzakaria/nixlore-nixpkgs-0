From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gpu-screen-recorder: add overlayUI option with UI package
Date: Mon, 11 May 2026 22:37:58 +0000
Message-ID: <519117.rc3222581020@nixpkgs.nixlore.dev>
In-Reply-To: <519117.patch.790b03919754@nixpkgs.nixlore.dev>
References: <519117@nixpkgs.nixlore.dev> <519117.patch.790b03919754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519117#discussion_r3222581020
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
> @@ -10,11 +10,18 @@ let
> [...]
> +  };
>  in
>  {
>    options = {
>      programs.gpu-screen-recorder = {
>        package = lib.mkPackageOption pkgs "gpu-screen-recorder" { };
> +      uiPackage = lib.mkPackageOption pkgs "gpu-screen-recorder-ui" { };
> +      notifPackage = lib.mkPackageOption pkgs "gpu-screen-recorder-notification" { };

Should these be `ui.package` and `ui.notifPackage` instead (not sure on the naming of the latter)?
