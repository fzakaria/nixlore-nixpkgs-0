From: "nmetschke" <nmetschke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psptool: init at 3.7
Date: Fri, 13 Nov 2026 20:40:50 +0000
Message-ID: <505730.rc4568432246@nixpkgs.nixlore.dev>
In-Reply-To: <505730.rc4565276902@nixpkgs.nixlore.dev>
References: <505730@nixpkgs.nixlore.dev> <505730.rc4565276902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505730#discussion_r4568432246
X-GitHub-Login: nmetschke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psptool/default.nix b/pkgs/development/python-modules/psptool/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "psptool";
> +  version = "3.7";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Changed it to fetch from GitHub
