From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: new workflow for kernel changes
Date: Tue, 23 Sep 2025 09:59:59 +0000
Message-ID: <444973.rc2371784440@nixpkgs.nixlore.dev>
In-Reply-To: <444973.rc2366286942@nixpkgs.nixlore.dev>
References: <444973@nixpkgs.nixlore.dev> <444973.rc2366286942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444973#discussion_r2371784440
X-GitHub-Login: Ma27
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

While I do trust your judgement on that matter, I think it makes sense to have this written down to make e.g. onboarding new people easier by providing suggestions on what to do.

Do you think we shold drop this entirely or reword it?
