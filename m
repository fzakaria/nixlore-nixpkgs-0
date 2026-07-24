From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] picard: bump python to 3.13, move update script comment to proper update script
Date: Fri, 24 Jul 2026 11:26:30 +0000
Message-ID: <544655.rc3644994724@nixpkgs.nixlore.dev>
In-Reply-To: <544655.patch.0c9d1fd9ea7a@nixpkgs.nixlore.dev>
References: <544655@nixpkgs.nixlore.dev> <544655.patch.0c9d1fd9ea7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544655#discussion_r3644994724
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
> @@ -108,6 +108,13 @@ pythonPackages.buildPythonApplication (finalAttrs: {
>      makeWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
>    '';
>  
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "release-(.*)"

Thanks!
