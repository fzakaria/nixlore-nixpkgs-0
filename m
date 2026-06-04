From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add readme
Date: Thu, 04 Jun 2026 10:29:33 +0000
Message-ID: <527771.rc3355300904@nixpkgs.nixlore.dev>
In-Reply-To: <527771.rc3354221341@nixpkgs.nixlore.dev>
References: <527771@nixpkgs.nixlore.dev> <527771.rc3354221341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527771#discussion_r3355300904
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/README.md b/pkgs/os-specific/linux/systemd/README.md
> @@ -0,0 +1,83 @@
> [...]
> +git checkout master
> +git worktree add ../systemd-changes systemd-changes
> +```
> +
> +4. Apply this patch to your master checkout of Nixpkgs so that all tests use
> +   the systemd package from the newly created worktree. This allows you to only
> +   rebuild the systemd package itself without having to build all the other
> +   packages that depend on systemd.

Imo it makes sense to at least do `nixosTests.simple-vm` against staging too. Its not THAT much of long-running compiles and should catch the worst of the issues of this category.
