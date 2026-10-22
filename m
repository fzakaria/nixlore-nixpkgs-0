From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: fix errors in watcher backend
Date: Thu, 22 Oct 2026 13:26:53 +0000
Message-ID: <577232.c6341918589@nixpkgs.nixlore.dev>
In-Reply-To: <577232@nixpkgs.nixlore.dev>
References: <577232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577232#issuecomment-6341918589
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much for this fix.

It looks like we can probably close #467848 and #522943 now since I believe this addresses both of those issues (both being duplicates of the underlying issue).

There is also #573990 however that issue seems to be requesting this fix at the bun level so it applies to all bun based pkgs rather than at the per-pkg level. Maybe it might be worthwhile to investigate moving this fix up to bun itself so that all bun based apps inherit the fix all together? I'm not sure what all that'd entail but it may be worthwhile to look into.
