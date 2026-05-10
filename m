From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64coopdx: Switch back to using `tag` instead of `rev` when fetching `src`
Date: Sun, 10 May 2026 08:22:59 +0000
Message-ID: <518516.r4259124870@nixpkgs.nixlore.dev>
In-Reply-To: <518516@nixpkgs.nixlore.dev>
References: <518516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518516#pullrequestreview-4259124870
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry, I got mixed up. The rev number *is* the same commit as tag `v1.4.1`. This is good to merge.

I verified by deleting the `hash =` line and then trying to build; it reports the same hash.

Reviewed-by: shelvacu <shelvacu@users.noreply.github.com>
