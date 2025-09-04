From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spectral-cube: 0.6.6-unstable-2025-06-11 -> 0.6.6
Date: Thu, 04 Sep 2025 14:01:34 +0000
Message-ID: <440123.rc2322290613@nixpkgs.nixlore.dev>
In-Reply-To: <440123.patch.82808ed101a6@nixpkgs.nixlore.dev>
References: <440123@nixpkgs.nixlore.dev> <440123.patch.82808ed101a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440123#discussion_r2322290613
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spectral-cube/default.nix b/pkgs/development/python-modules/spectral-cube/default.nix
> @@ -25,7 +25,7 @@
>  
>  buildPythonPackage rec {
>    pname = "spectral-cube";
> -  version = "0.6.6-unstable-2025-06-11";
> +  version = "0.6.6";

The `# tag =  "v${version}";` line needs below to be uncommented. Also the `rev` line needs to be removed, and the `hash` needs to be updated.
