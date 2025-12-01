From: "KevinEdry" <KevinEdry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beads: init at 0.27.2
Date: Mon, 01 Dec 2025 23:20:17 +0000
Message-ID: <464143.rc2579061441@nixpkgs.nixlore.dev>
In-Reply-To: <464143.rc2566941172@nixpkgs.nixlore.dev>
References: <464143@nixpkgs.nixlore.dev> <464143.rc2566941172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464143#discussion_r2579061441
X-GitHub-Login: KevinEdry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beads/package.nix b/pkgs/by-name/be/beads/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  # Tests require the bd binary to be in PATH
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Lightweight memory system for AI coding agents with graph-based issue tracking";
> +    homepage = "https://github.com/steveyegge/beads";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

I don't mind being the maintainer, i'll add myself.
