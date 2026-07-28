From: "KunyaKud" <KunyaKud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: update dependencies, set mainProgram, add pillow-jxl-plugin
Date: Tue, 28 Jul 2026 21:08:47 +0000
Message-ID: <543307.rc3669200434@nixpkgs.nixlore.dev>
In-Reply-To: <543307.rc3652306358@nixpkgs.nixlore.dev>
References: <543307@nixpkgs.nixlore.dev> <543307.rc3652306358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543307#discussion_r3669200434
X-GitHub-Login: KunyaKud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow-jxl-plugin/default.nix b/pkgs/development/python-modules/pillow-jxl-plugin/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pillow-jpegxl-plugin";
> +  version = "1.3.8";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {

Thanks for the info! It's now fetched from pypi.
