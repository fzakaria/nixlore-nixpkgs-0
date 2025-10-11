From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tt-topology: init at 1.2.13
Date: Sat, 11 Oct 2025 16:30:07 +0000
Message-ID: <444742.rc2423028545@nixpkgs.nixlore.dev>
In-Reply-To: <444742.rc2422967858@nixpkgs.nixlore.dev>
References: <444742@nixpkgs.nixlore.dev> <444742.rc2422967858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444742#discussion_r2423028545
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tt-topology/default.nix b/pkgs/development/python-modules/tt-topology/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +  ];
> +
> +  dependencies = [
> +    black

Yeah, idk why they mark it as a runtime dependency
https://github.com/tenstorrent/tt-topology/blob/b31ef422baa92e6b9d6f1af87dc7765dc306a93b/pyproject.toml#L29
