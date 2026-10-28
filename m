From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 1.5.5 -> 2.0.1
Date: Wed, 28 Oct 2026 18:53:51 +0000
Message-ID: <579495.c6477789822@nixpkgs.nixlore.dev>
In-Reply-To: <579495@nixpkgs.nixlore.dev>
References: <579495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579495#issuecomment-6477789822
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#576954 is merged.

#579992 proposes to fix the excessive logging output issue prior to duckdb 2.0. However, if @jonasgloning agrees, we could consider reviewing this PR instead.

@TimQuelch , if you look back through the history of recent duckdb PRs that have been merged like https://github.com/NixOS/nixpkgs/pull/545407 , you'll note we have started targeting PRs that modify the duckdb derivation like this one at the `staging` branch rather than `master` due to the large number of derivations in the duckdb closure https://github.com/NixOS/nixpkgs/pull/579495#pullrequestreview-5661711054. Could you rebase upon and retarget to staging instead of master?
