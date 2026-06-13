From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/treefmt: use wrapper from `pkgs.treefmt`
Date: Sat, 13 Jun 2026 13:06:06 +0000
Message-ID: <530947.rc3407992508@nixpkgs.nixlore.dev>
In-Reply-To: <530947.rc3407663486@nixpkgs.nixlore.dev>
References: <530947@nixpkgs.nixlore.dev> <530947.rc3407663486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530947#discussion_r3407992508
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/treefmt.nix b/ci/treefmt.nix
> @@ -1,122 +1,179 @@
> [...]
> +          "*.mts"
> +          "*.cjs"
> +          "*.cts"
> +          "*.jsx"
> +          "*.tsx"
> +          "*.d.ts"
> +          "*.d.cts"
> +          "*.d.mts"

Personally, I'd vote to keep them just in case.

I guess tsx and jsx are pretty unlikely to be added in-tree, so maybe drop those?

No strong opinion either way. Drop them all if you think that makes more sense, or keep them all if you think they're likely to be useful.
