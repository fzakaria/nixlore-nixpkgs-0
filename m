From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] traceway-cli: init at 1.8.14
Date: Thu, 09 Jul 2026 12:44:55 +0000
Message-ID: <528966.rc3551650295@nixpkgs.nixlore.dev>
In-Reply-To: <528966.patch.99e6077e3c39@nixpkgs.nixlore.dev>
References: <528966@nixpkgs.nixlore.dev> <528966.patch.99e6077e3c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528966#discussion_r3551650295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/traceway-cli/package.nix b/pkgs/by-name/tr/traceway-cli/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  vendorHash = "sha256-T+LtdUo8Cog+lECRVaRS/+ARqU6zHNXfIAc6P7n/OfE=";
> +
> +  # Build only the CLI entrypoint, relative to sourceRoot (cli/).
> +  subPackages = [ "cmd/traceway" ];
> +
> +  # The version string is injected into `var version` in `package main`
> +  # (cli/cmd/traceway/version.go), so the ldflags path is the bare `main.version`.

```suggestion
```
