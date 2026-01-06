From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pygls_2: init at 2.0.0
Date: Tue, 06 Jan 2026 09:57:36 +0000
Message-ID: <455573.rc2664350564@nixpkgs.nixlore.dev>
In-Reply-To: <455573.rc2664251644@nixpkgs.nixlore.dev>
References: <455573@nixpkgs.nixlore.dev> <455573.rc2664251644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455573#discussion_r2664350564
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13130,7 +13130,15 @@ self: super: with self; {
> [...]
> +  pygls = pygls_1;
> +
> +  pygls_1 = callPackage ../development/python-modules/pygls/1.nix {
> +    lsprotocol = lsprotocol_2023;
> +  };
> +
> +  pygls_2 = callPackage ../development/python-modules/pygls/2.nix {
> +    lsprotocol = lsprotocol_2025;

> Only unversioned attributes (e.g. `pydantic`, but not `pypdantic_1`) can be included in `dependencies`, since due to `PYTHONPATH` limitations we can only ever support a single version for libraries without running into duplicate module name conflicts.
