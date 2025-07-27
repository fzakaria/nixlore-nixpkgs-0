From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mcp: 1.9.4 -> 1.12.2, and fix dependent packages build failures
Date: Sun, 27 Jul 2025 17:42:31 +0000
Message-ID: <428733.c3124562118@nixpkgs.nixlore.dev>
In-Reply-To: <428733@nixpkgs.nixlore.dev>
References: <428733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428733#issuecomment-3124562118
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had opened up #427011, but I haven't had time to review the other dependent failures. 

Right, I should make it a habit to first check for other PRs. Sorry about that. 😅
I've adopted your changes to the disabledTests list and the removal of the unused stdenv input.

> @bryanhonof are you interested in joining the maintainer list with me? 😄

Sure, sounds like fun. I was going to spend a little time looking through some of those dependent failures
Although I'm getting the feeling it's due to some API changes in the library.
