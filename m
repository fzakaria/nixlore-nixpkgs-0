From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mealie: 3.16.0 -> 3.19.3
Date: Mon, 08 Jun 2026 13:42:59 +0000
Message-ID: <529500.rc3373652705@nixpkgs.nixlore.dev>
In-Reply-To: <529500.patch.6c1076f48007@nixpkgs.nixlore.dev>
References: <529500@nixpkgs.nixlore.dev> <529500.patch.6c1076f48007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529500#discussion_r3373652705
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -208,7 +208,10 @@ pythonpkgs.buildPythonApplication rec {
>    passthru = {
>      inherit frontend;
>      updateScript = nix-update-script {
> -      extraArgs = [ "-s" "frontend" ];
> +      extraArgs = [
> +        "-s"
> +        "frontend"
> +      ];

Please squash into the previous commit.
