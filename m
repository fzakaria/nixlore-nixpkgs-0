From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: Adjust stdenv.*Platform.rust.rustcTargetSpec for ELFv2 glibc ppc64
Date: Mon, 23 Feb 2026 01:38:20 +0000
Message-ID: <493084.c3942116803@nixpkgs.nixlore.dev>
In-Reply-To: <493084@nixpkgs.nixlore.dev>
References: <493084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493084#issuecomment-3942116803
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I'll rebase~~ I have rebased https://github.com/NixOS/nixpkgs/pull/446668 some time later this week. PTAL

I think this is the nicest way to get custom target JSON working - although having target JSON files in-tree doesn't look particularly nice, I'm hoping that at least it could be temporary, until maaaybe upstream rustc adds a elfv2 variant.
