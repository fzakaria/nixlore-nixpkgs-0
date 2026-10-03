From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: nudge and draft stale merge-conflicted PRs
Date: Sat, 03 Oct 2026 21:49:19 +0000
Message-ID: <534652.rc4174995964@nixpkgs.nixlore.dev>
In-Reply-To: <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
References: <534652@nixpkgs.nixlore.dev> <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534652#discussion_r4174995964
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/stale-conflict.ts b/ci/github-script/stale-conflict.ts
> @@ -0,0 +1,228 @@
> [...]
> +      return core.error(
> +        `#${item.number} - stale-conflict: rebase nudge failed: ${errorMessage(e)}`,
> +      )
> +    }
> +    return log('stale-conflict', 'posted rebase nudge')
> +  }
> +
> +  // Already drafted after the nudge: nothing left to do.

How is this reachable if we skip draft PRs above?
