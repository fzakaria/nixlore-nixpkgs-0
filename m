From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github: drop `x86_64-darwin`
Date: Mon, 22 Jun 2026 21:07:50 +0000
Message-ID: <492160.r4548107613@nixpkgs.nixlore.dev>
In-Reply-To: <492160@nixpkgs.nixlore.dev>
References: <492160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492160#pullrequestreview-4548107613
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> This will apply to the stable release branches too, but that seems unavoidable: we use `nixpkgs-unstable` in `ci/pinned.json`, which means that the development shell for stable release branches is based on the unstable branch. Once we drop support for a system on the unstable branch, it can no longer be used for Nixpkgs development on the next pin, even when targeting already‐released stable branches.
> 
> Since Nixpkgs contributors would generally be expected to be less likely to be using deprecated platforms, and we usually operate with a backport workflow where changes target the unstable branch first, this is probably acceptable. A potential alternative would be to pin the stable branch for CI instead.

I copied this commit message into the PR description for visibility, as someone may have a strong argument either way. Personally, I'm on the fence but I think your case for "keeping it simple" and dropping x86_64-darwin on all branch's CI seems reasonable.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
