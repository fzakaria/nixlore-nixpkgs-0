From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] daqp: init at 0.9.1, python3Packages.daqp: 0.8.4 -> 0.9.1, tsid: add daqp support
Date: Mon, 31 Aug 2026 19:17:04 +0000
Message-ID: <542223.rc3897590900@nixpkgs.nixlore.dev>
In-Reply-To: <542223.patch.deb4bc8dd7d1@nixpkgs.nixlore.dev>
References: <542223@nixpkgs.nixlore.dev> <542223.patch.deb4bc8dd7d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542223#discussion_r3897590900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/daqp/default.nix b/pkgs/development/python-modules/daqp/default.nix
> @@ -9,21 +9,20 @@
>  }:
>  buildPythonPackage (finalAttrs: {
>    pname = "daqp";
> -  version = "0.8.4";
> +  version = "0.9.1";
>    pyproject = true;
>  
>    src = fetchFromGitHub {

Please inherit this from the pkgs.daqp to keep them in sync.
