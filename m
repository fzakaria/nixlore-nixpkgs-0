From: "spwhitton" <spwhitton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ld-wrapper.sh: Fix the fix for #454199 & add a fast path to symlink resolution
Date: Wed, 28 Oct 2026 09:41:48 +0000
Message-ID: <566486.c6465654677@nixpkgs.nixlore.dev>
In-Reply-To: <566486@nixpkgs.nixlore.dev>
References: <566486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566486#issuecomment-6465654677
X-GitHub-Login: spwhitton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk No problem.  I had asked an LLM to generate a fix but hadn't
read it carefully yet, so seems better just to go with your fix.

Anders Kaseorg [27/Oct  2:47pm -07] wrote:
> andersk left a comment (NixOS/nixpkgs#566486)
>
> Follow-up:
>
> - #579802
>
> implements the left-to-right walk I described above. It includes @roberth's regression tests from here (credited as co-author), along with tests for ancestor symlinks and for `..` after a symlink, both inside and outside the store.
>
> @spwhitton, I hope I’m not stepping on your re-roll. I'd appreciate your review, and if you've already started on something, I'm happy to compare notes or fold it in!

-- 
Sean Whitton
