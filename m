From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix build of packages maintained by me
Date: Mon, 11 Aug 2025 09:36:45 +0000
Message-ID: <432634.c3173958682@nixpkgs.nixlore.dev>
In-Reply-To: <432634@nixpkgs.nixlore.dev>
References: <432634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432634#issuecomment-3173958682
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> carefully considered filenames, attribute names, and/or comments; these should explain the patch's intention.

Well, I do link to the issue/PR. That gives more context than a fixed comment that might even turn out to be the wrong explanation depending on how the issue/PR evolves. 
In theory one could add both, but I think an issue/PR is of higher priority as it interacts with upstream.
I see the "at a glance" benefit of inlining some text in a comment here, but I'm not sure it's worth the overhead and (admittedly rare) false positives.

Note that when it comes to the specific concern of knowing at a glance whether a jailbreak/patch can be removed, we have the means to do that automatically, a-la #384591
