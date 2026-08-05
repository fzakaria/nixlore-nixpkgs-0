From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "linux: add MODULE_DECOMPRESS to common-config.nix"
Date: Wed, 05 Aug 2026 06:36:42 +0000
Message-ID: <549398.c5188418763@nixpkgs.nixlore.dev>
In-Reply-To: <549398@nixpkgs.nixlore.dev>
References: <549398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549398#issuecomment-5188418763
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The makefiles @jmbaur's referring to would be makefiles in the out-of-tree project itself, not makefiles in nixpkgs.
> 
> Again, we should _really_ just build all the module packages and literally check their output files to figure out which ones are broken. That should be very trivial and will comprehensively identify the problem packages without any ambiguity.

Agreed! I will not have time to do this until tomorrow, so unless someone else can go for it or we feel we shouldn't have this breakage for that long, we'd probably be best off merging this PR for now.
