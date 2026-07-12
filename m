From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] firefox-beta-unwrapped: 152.0b10 -> 153.0b13; firefox-devedition-unwrapped: 152.0b1 -> 153.0b13
Date: Sun, 12 Jul 2026 21:26:18 +0000
Message-ID: <541193.c4952835942@nixpkgs.nixlore.dev>
In-Reply-To: <541193@nixpkgs.nixlore.dev>
References: <541193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541193#issuecomment-4952835942
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm familiar with the doc. Just as a common-sense thing, I don't think it should be considered ‘mangling’ to exclude an earlier commit from the record when every single line touched by that commit is wholly replaced by a later commit in the same PR. My understanding is that the point of these guidelines is to ensure that divergent content doesn't make it into release branches, and so when no new characters were added to the file that aren't accounted for by the later commit, and nothing was removed that is present in the later commit, I don't see the issue with resolving the conflict manually.

But I've included it anyway because I don't particularly want to fight about it.
