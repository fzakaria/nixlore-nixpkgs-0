From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Mon, 20 Oct 2025 00:31:07 +0000
Message-ID: <443747.rc2443584168@nixpkgs.nixlore.dev>
In-Reply-To: <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r2443584168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gophernicus.nix b/nixos/modules/services/misc/gophernicus.nix
> @@ -0,0 +1,229 @@
> [...]
> +      type = lib.types.listOf lib.types.package;
> +      description = ''
> +        Packages with content in {file}`/bin` that should be available to gophernicus.
> +
> +        This will be provided as {env}`PATH` to both gophermaps, cgi scripts and filters.
> +
> +        Note that if you override this setting, it will remove all of the packages
> +        set by default.

```suggestion
```
