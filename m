From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/periodic-merge: replace commenting action with `gh` cli
Date: Tue, 31 Mar 2026 13:24:18 +0000
Message-ID: <505151.r4037363607@nixpkgs.nixlore.dev>
In-Reply-To: <505151@nixpkgs.nixlore.dev>
References: <505151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505151#pullrequestreview-4037363607
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice! Exciting to see them implement this as a linting rule.

For the record, any non-trivial steps should prefer `github-script` and/or an in-tree JS script. But for trivial one-liners, it's fine\* to use the `gh` cli, imo.

_\*better, even_

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
