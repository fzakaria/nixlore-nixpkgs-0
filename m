From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inventree-part-import: init at 1.9.2
Date: Mon, 11 May 2026 07:39:03 +0000
Message-ID: <485482.rc3217068570@nixpkgs.nixlore.dev>
In-Reply-To: <485482.patch.0cb26dfee792@nixpkgs.nixlore.dev>
References: <485482@nixpkgs.nixlore.dev> <485482.patch.0cb26dfee792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485482#discussion_r3217068570
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/error-helper/default.nix b/pkgs/development/python-modules/error-helper/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    hash = "sha256-7kbzGmidsZzhoE5p9Ddjn6oDc+HUzkN02ykS0e0JodY=";
> +  };
> +
> +  build-system = [
> +    hatchling
> +  ];
> +
> +  # Package has no tests

```suggestion
  # No tests in the Pypi archive.
```
