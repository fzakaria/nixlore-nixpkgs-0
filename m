From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.asap3: init at 3.13.9
Date: Thu, 02 Oct 2025 05:22:48 +0000
Message-ID: <447677.rc2396963716@nixpkgs.nixlore.dev>
In-Reply-To: <447677.patch.e74deccf5cd3@nixpkgs.nixlore.dev>
References: <447677@nixpkgs.nixlore.dev> <447677.patch.e74deccf5cd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447677#discussion_r2396963716
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asap3/default.nix b/pkgs/development/python-modules/asap3/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    numpy
> +    ase
> +  ];
> +
> +  meta = {
> +    description = "ASAP - As Soon As Possible, Accelerated Simuations and Potentials";
> +    homepage = "https://asap3.readthedocs.io/en/latest/index.html";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.lgpl3Only;
```
https://gitlab.com/asap/asap/-/blob/5ed2b800b24834ae959355284063d578785f0e17/pyproject.toml#L10
