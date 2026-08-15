From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtexprintf: init at 1.31
Date: Sat, 15 Aug 2026 06:55:14 +0000
Message-ID: <550552.rc3788777933@nixpkgs.nixlore.dev>
In-Reply-To: <550552.patch.fab224be86a5@nixpkgs.nixlore.dev>
References: <550552@nixpkgs.nixlore.dev> <550552.patch.fab224be86a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550552#discussion_r3788777933
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtexprintf/package.nix b/pkgs/by-name/li/libtexprintf/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  enableParallelBuilding = true;
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +
> +  meta = {

New packages without maintainers are not accepted; please add yourself in a separate commit by following the instructions in [maintainers/README.md](https://github.com/NixOS/nixpkgs/tree/master/maintainers/README.md). (Please add it as the first commit in this PR instead of in another PR.)
