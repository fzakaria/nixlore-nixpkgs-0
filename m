From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.peeringdb: init at 2.3.0
Date: Sun, 19 Oct 2025 13:00:42 +0000
Message-ID: <444659.rc2443302341@nixpkgs.nixlore.dev>
In-Reply-To: <444659.patch.cb33153cbad5@nixpkgs.nixlore.dev>
References: <444659@nixpkgs.nixlore.dev> <444659.patch.cb33153cbad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444659#discussion_r2443302341
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/confu/default.nix b/pkgs/development/python-modules/confu/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "confu";
> +  version = "1.9.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-vJIdLPFOzL/8oTHnUUmF1dMgGHVlr+cxyHo2fSnNK4c=";
> +  };

Strong preference for pulling from the SCM repo, rather than the PyPi redist.
