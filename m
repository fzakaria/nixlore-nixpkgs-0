From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: fix many missing srcs in python3Packages
Date: Mon, 15 Dec 2025 21:17:35 +0000
Message-ID: <470777.rc2620878168@nixpkgs.nixlore.dev>
In-Reply-To: <470777.rc2620796261@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev> <470777.rc2620796261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777#discussion_r2620878168
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colanderalchemy/default.nix b/pkgs/development/python-modules/colanderalchemy/default.nix
> @@ -7,7 +7,7 @@
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "colanderclchemy";
> +  pname = "ColanderAlchemy";

Thank you, I missed this! A few of the fetchPypi break normalization in addition to this. I will push some fixes.

edit: I misunderstood. Fixed this one, but I don't think there are multiple of these
