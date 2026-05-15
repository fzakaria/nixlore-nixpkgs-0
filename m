From: "MegaManSec" <MegaManSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gixy: 0.1.21 -> 0.13.0; RFC: switch to maintained fork
Date: Fri, 15 May 2026 18:53:51 +0000
Message-ID: <471466.c4462472762@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466#issuecomment-4462472762
X-GitHub-Login: MegaManSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have strong reservations about this fork reading stuff like https://github.com/dvershinin/gixy/issues/105 which seemingly rejects nginx config that is valid and has no issues except that thei rimplementation cannot parse it.

You may be more interested in https://github.com/MegaManSec/Gixy-Next, then. If you haven't realized, but 99% of the comments from dvershinin are written by an LLM, as his much of his code (which is broken). The issue you are talking about is fixed in Gixy-Next.

An astute reader may see commits like https://github.com/dvershinin/gixy/commit/75a7f99111979c430a75eeae1f0ee8055b70288e and think, "his LLM was trying to demonstrate that a map-defined variable is visible inside a return body. The LLM tried to guard against the bug from issue #105. And yet, the LLM wrote the fixture with map before server, and the author, not understanding what they're doing, chose the configuration that was never broken, so the test passed and proved literally nothing." See https://joshua.hu/gixy-ng-ai-slop-gixy-next-maintained#examplecom-does-not-need-to-contain- for more.
