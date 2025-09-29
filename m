From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: new workflow for kernel changes
Date: Mon, 29 Sep 2025 07:34:36 +0000
Message-ID: <444973.rc2386982147@nixpkgs.nixlore.dev>
In-Reply-To: <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
References: <444973@nixpkgs.nixlore.dev> <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444973#discussion_r2386982147
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/linux.section.md b/doc/packages/linux.section.md
> @@ -105,3 +105,56 @@ $ make -C $dev/lib/modules/*/build M=$(pwd)/drivers/net/ethernet/mellanox module
> [...]
> +## Maintainer information {#sec-linux-kernel-maintainer-information}
> +
> +### Updating kernels {#sec-linux-updates}
> +
> +Updating all kernels can be done with the following script:
> +
> +```ShellSession
> +$ ./pkgs/os-specific/linux/kernel/update.sh

[nit]

```suggestion
$ pkgs/os-specific/linux/kernel/update.sh
```
