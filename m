From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ib-async: init at 2.1.0, aeventkit: init at 2.1.0
Date: Thu, 27 Aug 2026 13:12:49 +0000
Message-ID: <554478.rc3872020972@nixpkgs.nixlore.dev>
In-Reply-To: <554478.rc3858235114@nixpkgs.nixlore.dev>
References: <554478@nixpkgs.nixlore.dev> <554478.rc3858235114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554478#discussion_r3872020972
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ib-async/default.nix b/pkgs/development/python-modules/ib-async/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    src = fetchPypi {
> +      inherit (finalAttrs) pname version;
> +      hash = "sha256-3jnCyl3HsDRPLrqG9J1hQBnSnwYPxOvIpBeJamILVqc=";
> +    };
> +    pyproject = true;
> +    build-system = [ setuptools ];
> +  });
> +in

Yeah, just remove the pin via substituteInPlace in postPatch or better use pythonRelaxDeps
