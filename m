From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "linux: add MODULE_DECOMPRESS to common-config.nix"
Date: Wed, 05 Aug 2026 06:29:57 +0000
Message-ID: <549398.c5188368127@nixpkgs.nixlore.dev>
In-Reply-To: <549398@nixpkgs.nixlore.dev>
References: <549398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549398#issuecomment-5188368127
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The makefiles @jmbaur's referring to would be makefiles in the out-of-tree project itself, not makefiles in nixpkgs.

Again, we should *really* just build all the module packages and literally check their output files to figure out which ones are broken. That should be very trivial and will comprehensively identify the problem packages without any ambiguity.
