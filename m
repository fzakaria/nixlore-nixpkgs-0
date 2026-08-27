From: "kaveh-ahmadian" <kaveh-ahmadian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-initrd-ng: fails on NixOS 26.05+ due to ncurses 6.6 case-hack broken symlinks in initrd
Date: Thu, 27 Aug 2026 06:24:53 +0000
Message-ID: <550124.c5435195645@nixpkgs.nixlore.dev>
In-Reply-To: <550124@nixpkgs.nixlore.dev>
References: <550124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550124#issuecomment-5435195645
X-GitHub-Login: kaveh-ahmadian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the suggestion @GeekDuanLian !

I haven't had a chance to test it yet (for the time being, I have abandoned the path that led me here), but found that this nix config resolution unfortunately doesn't work for solutions that explicitly enable case hacks (like nix2container, which also seems to cause issues with ncurses' terminfo paths when cross-compiling Linux from Darwin hosts).
