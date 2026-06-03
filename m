From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.insightface: 0.7.3 -> 1.0.1
Date: Wed, 03 Jun 2026 10:04:02 +0000
Message-ID: <525339.rc3347570309@nixpkgs.nixlore.dev>
In-Reply-To: <525339.patch.7a5f7080e4fe@nixpkgs.nixlore.dev>
References: <525339@nixpkgs.nixlore.dev> <525339.patch.7a5f7080e4fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525339#discussion_r3347570309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/insightface/default.nix b/pkgs/development/python-modules/insightface/default.nix
> @@ -40,23 +40,30 @@ buildPythonPackage rec {
> [...]
> +  optional-dependencies = {
> +    gui = [
> +      pillow
> +      pyside6
> +      reportlab
> +      scikit-learn
> +    ];
> +    face3d = [

The docs read like some env must be set for this to compile. I did not check this locally, but do you expect that to work oob?
