From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.changefinder: drop
Date: Sun, 26 Jul 2026 00:56:02 +0000
Message-ID: <541974.rc3651393365@nixpkgs.nixlore.dev>
In-Reply-To: <541974.patch.c281ead2c563@nixpkgs.nixlore.dev>
References: <541974@nixpkgs.nixlore.dev> <541974.patch.c281ead2c563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541974#discussion_r3651393365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/changefinder/default.nix b/pkgs/development/python-modules/changefinder/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage {
>    pname = "changefinder";
> -  version = "unstable-2024-03-24";
> +  version = "0.1";

I am not sure if upstream does proper versioning https://github.com/shunsukeaihara/changefinder/commit/58c8c32f127b9e46f9823f36221f194bdb6f3f8b
