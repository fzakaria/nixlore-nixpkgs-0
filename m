From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: new workflow for kernel changes
Date: Sat, 27 Sep 2025 13:18:49 +0000
Message-ID: <444973.rc2384164355@nixpkgs.nixlore.dev>
In-Reply-To: <444973.rc2366286942@nixpkgs.nixlore.dev>
References: <444973@nixpkgs.nixlore.dev> <444973.rc2366286942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444973#discussion_r2384164355
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/linux.section.md b/doc/packages/linux.section.md
> @@ -105,3 +105,57 @@ $ make -C $dev/lib/modules/*/build M=$(pwd)/drivers/net/ethernet/mellanox module
> [...]
> +
> +```ShellSession
> +$ ./pkgs/os-specific/linux/kernel/update.sh
> +```
> +
> +The change gets submitted like this:
> +
> +* Confirm the kernels by either booting them directly on hardware or at least smoke-testing with `nixosTests.kernel-generic`.

I'd not mention it — there's no reason to make contributors do it if I'm going to merge it anyway.
