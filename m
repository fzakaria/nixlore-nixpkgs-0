From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] dprint: 0.54.0 -> 0.55.1
Date: Thu, 22 Oct 2026 06:20:32 +0000
Message-ID: <577196.c6334209840@nixpkgs.nixlore.dev>
In-Reply-To: <577196@nixpkgs.nixlore.dev>
References: <577196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577196#issuecomment-6334209840
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build --dry-run nixpkgs/untrusted/ci --arg nixpkgs ./nixpkgs/untrusted-pinned -A lib-tests-lix
error: attribute 'lib-tests-lix' in selection path 'lib-tests-lix' not found
nix-build-uncached: --dry-run failed: exit status 1
```

This CI error seems unrelated to this change. Also happened in other PRs. It might be related to https://github.com/NixOS/nixpkgs/pull/574183#issuecomment-6330261190
