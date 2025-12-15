From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: fix many missing srcs in python3Packages
Date: Mon, 15 Dec 2025 21:12:33 +0000
Message-ID: <470777.rc2620865160@nixpkgs.nixlore.dev>
In-Reply-To: <470777.patch.1a2dec1b4fb7@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev> <470777.patch.1a2dec1b4fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777#discussion_r2620865160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
> @@ -16,7 +16,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pomegranate";
> -  version = "1.1.2";
> +  version = "1.1.0";
>    pyproject = true;

Is the hash still correct?
