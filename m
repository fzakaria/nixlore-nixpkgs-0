From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] revert stale review removal
Date: Tue, 19 May 2026 04:28:01 +0000
Message-ID: <521723.c4484379322@nixpkgs.nixlore.dev>
In-Reply-To: <521723@nixpkgs.nixlore.dev>
References: <521723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521723#issuecomment-4484379322
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaniels5757, sorry, I thought #521625 was the fix for this team representative problem. Why are we still reverting?

https://github.com/NixOS/nixpkgs/pull/521625#issuecomment-4480852856 is a separate problem and has existed for a long time, even before the review revoke implementation. If I were to fix this now (by opening a PR), it would probably get merge conflicts when we re-apply the revoke stale reviewer commit(s), since it requires quite a similar structure.
