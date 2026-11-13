From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psptool: init at 3.7
Date: Fri, 13 Nov 2026 15:31:43 +0000
Message-ID: <505730.rc4565276902@nixpkgs.nixlore.dev>
In-Reply-To: <505730.patch.6b41dc3b1da9@nixpkgs.nixlore.dev>
References: <505730@nixpkgs.nixlore.dev> <505730.patch.6b41dc3b1da9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505730#discussion_r4565276902
X-GitHub-Login: SuperSandro2000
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

I missed that the first time: we want to fetch from github with fetchFromGitHub and particularly the 3.7 tag. https://github.com/PSPReverse/PSPTool/releases/tag/3.7
