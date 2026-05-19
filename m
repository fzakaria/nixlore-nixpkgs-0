From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] revert stale review removal
Date: Tue, 19 May 2026 08:08:44 +0000
Message-ID: <521723.c4485701407@nixpkgs.nixlore.dev>
In-Reply-To: <521723@nixpkgs.nixlore.dev>
References: <521723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521723#issuecomment-4485701407
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we still reverting?

In general, it's better to revert quickly to keep CI in a functional state. Sometimes that means we revert things that may not _need_ to be reverted, just to be on the safe side. Don't take it personally, it's not a value judgement.

> If I were to fix this now (by opening a PR), it would probably get merge conflicts when we re-apply the revoke stale reviewer commit(s), since it requires quite a similar structure.

Any fix can be based on a re-apply or a rework, as appropriate. No need for conflicts.

If team re-requests truly are a separate long standing issue, and there are no other issues identified, then we could also consider a re-apply without a fix, which would conflict _if_ a fix was developed without this applied.
