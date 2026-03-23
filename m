From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.radicle: Update documentation
Date: Mon, 23 Mar 2026 21:05:57 +0000
Message-ID: <498543.rc2977597337@nixpkgs.nixlore.dev>
In-Reply-To: <498543.patch.791d92c20f93@nixpkgs.nixlore.dev>
References: <498543@nixpkgs.nixlore.dev> <498543.patch.791d92c20f93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498543#discussion_r2977597337
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
> @@ -129,7 +129,18 @@ in
> [...]
> +      enable = lib.mkOption {
> +        default = false;
> +        example = true;
> +        description = ''
> +          Whether to enable Radicle Seed Node.
> +
> +          Enabling the service will also add a `rad-system` script to
> +          `environment.systemPackages`. This scripts runs the `rad` command

```suggestion
          `environment.systemPackages`. This script runs the `rad` command
```
