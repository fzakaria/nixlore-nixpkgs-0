From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timetrap: set pname and version
Date: Sun, 22 Feb 2026 14:16:07 +0000
Message-ID: <485909.rc2837899656@nixpkgs.nixlore.dev>
In-Reply-To: <485909.rc2751434271@nixpkgs.nixlore.dev>
References: <485909@nixpkgs.nixlore.dev> <485909.rc2751434271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485909#discussion_r2837899656
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timetrap/package.nix b/pkgs/by-name/ti/timetrap/package.nix
> @@ -28,7 +28,8 @@ let
>  in
>  
>  stdenv.mkDerivation {
> -  name = "timetrap";
> +  pname = "timetrap";
> +  version = "1.15.5";

I think using `inherit (ttBundlerApp) version;` is a bit more readable but both are fine :)
