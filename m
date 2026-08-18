From: "ethanthoma" <ethanthoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.streamingjson: init at 0.0.5
Date: Tue, 18 Aug 2026 22:05:30 +0000
Message-ID: <459699.rc3808298682@nixpkgs.nixlore.dev>
In-Reply-To: <459699.rc3629407766@nixpkgs.nixlore.dev>
References: <459699@nixpkgs.nixlore.dev> <459699.rc3629407766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459699#discussion_r3808298682
X-GitHub-Login: ethanthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/streamingjson/default.nix b/pkgs/development/python-modules/streamingjson/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "streamingjson";
> +  version = "0.0.5";
> +  pyproject = true;
> +

done
