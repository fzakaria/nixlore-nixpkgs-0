From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] versionCheckHook: use current coreutils env
Date: Sat, 27 Dec 2025 16:07:00 +0000
Message-ID: <474203.c3694065236@nixpkgs.nixlore.dev>
In-Reply-To: <474203@nixpkgs.nixlore.dev>
References: <474203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474203#issuecomment-3694065236
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like the root cause is that the bootstrap tools use coreutils 9.4, and --argv0 was added in coreutils 9.5 ([coreutils/coreutils@193449b](https://github.com/coreutils/coreutils/commit/193449b17334649a2abcbca589544d858fca92a1)). Maybe the better solution is to update the bootstrap tarballs, in that case?

OK thanks for explaining. I'm still a bit confused though as for `gzip.passthru.tests` because I don't see them in branch `master`, and in #474210 I don't see anything related to `versionCheckHook`. Maybe you could cherry pick the commit here to #474210 and then it'll be easier to see the changes? I won't mind reviewing the rest of #474210 which looks good on first sight :).
