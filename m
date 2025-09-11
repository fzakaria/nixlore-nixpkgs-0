From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmrig-cuda{,-mo}: init at 6.22.1{,-mo1}
Date: Thu, 11 Sep 2025 12:59:18 +0000
Message-ID: <441494.rc2340741266@nixpkgs.nixlore.dev>
In-Reply-To: <441494.patch.99d4c189314a@nixpkgs.nixlore.dev>
References: <441494@nixpkgs.nixlore.dev> <441494.patch.99d4c189314a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441494#discussion_r2340741266
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmrig-cuda/package.nix b/pkgs/by-name/xm/xmrig-cuda/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-krS0ygKclXDLti24PDnBFUetOAYkYM8jty4C3PSOEWY=";
> +  };
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/xmrig/xmrig-cuda/pull/155.patch";
> +      hash = "sha256-JZbTz0DxVSF2/jP4IT2V6mnLa1SRneUTLmiWU8QzPmE=";
> +    })

Since the PR hasn't been merged, it may change if the author force-pushes it. I'd recommend either fetching the two patches in the PR by commit (which should stick around forever) or vendoring them in-tree.
