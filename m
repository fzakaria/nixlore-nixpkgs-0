From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 3.0.24-unstable-2026-10-07
Date: Fri, 09 Oct 2026 03:28:41 +0000
Message-ID: <558714.c6073676009@nixpkgs.nixlore.dev>
In-Reply-To: <558714@nixpkgs.nixlore.dev>
References: <558714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558714#issuecomment-6073676009
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review. I've already substantially overhauled and modernized this package and added many more tests on a local branch, including the GUI tests that you were referring to. That work addresses these issues and several others.                                                                

I believe we should get this merged first and then I'll submit the modernization PR. (if you are wondering how a PR only 1 month old can be modernized, much of the packaging was adapted from PerchunPak's closed PR from *last year*)

In the meantime, I've ported the fixes for the issues you pointed out. For the GUI testing, that will come in my modernization PR
