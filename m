From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/forgejo-runner: init
Date: Sat, 15 Aug 2026 16:23:43 +0000
Message-ID: <529621.rc3789753535@nixpkgs.nixlore.dev>
In-Reply-To: <529621.patch.8572535e7349@nixpkgs.nixlore.dev>
References: <529621@nixpkgs.nixlore.dev> <529621.patch.8572535e7349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529621#discussion_r3789753535
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,529 @@
> [...]
> +                    type `docker' configured, but no compatible container runtime enabled.
> +
> +                    You need to enable either
> +                    `config.virtualisation.docker.enable' or
> +                    `config.virtualisation.podman.enable'.
> +
> +                    If you are absolutely sure what you are doing
> +                    and are certain this is wrong, may can set

```suggestion
                    and are certain this is wrong, you can set
```
