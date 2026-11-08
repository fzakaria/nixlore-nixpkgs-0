From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.anki-mac-helper: fix build and add update script
Date: Sun, 08 Nov 2026 20:08:54 +0000
Message-ID: <584031.c6726484601@nixpkgs.nixlore.dev>
In-Reply-To: <584031@nixpkgs.nixlore.dev>
References: <584031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584031#issuecomment-6726484601
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually now that I think about it, it might be possible to have the Anki update script update the helper as well using something like `_experimental-update-script-combinators.sequence`? I can take a look into that since it'd be the best of both imo, in that the Mac helper won't break and we can respect the upstream version.

Ok I've pushed commits to make this PR instead respect the upstream version. It also uses the combinator for `anki` to also bump the version of the helper package as needed via a new update script. I think this should be a good setup? But let me know what you think
