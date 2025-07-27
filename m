From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.beetcamp: init at 0.22.0
Date: Sun, 27 Jul 2025 08:18:22 +0000
Message-ID: <428185.rc2233859888@nixpkgs.nixlore.dev>
In-Reply-To: <428185.patch.290fffd83498@nixpkgs.nixlore.dev>
References: <428185@nixpkgs.nixlore.dev> <428185.patch.290fffd83498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428185#discussion_r2233859888
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beetcamp/default.nix b/pkgs/development/python-modules/beetcamp/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +buildPythonPackage {
> +  inherit pname version;
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-hSmEamRW6LvP6rOh4zzOIJ9Lm2FhykpIFwEOgVcagSU=";
> +  };

Would be preferable to fetch from original source https://github.com/snejus/beetcamp
