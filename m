From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-26.05] darwin.libffi: fix crashes loading the trampoline dylib on macOS 27
Date: Tue, 25 Aug 2026 12:01:34 +0000
Message-ID: <556086.c5410073221@nixpkgs.nixlore.dev>
In-Reply-To: <556086@nixpkgs.nixlore.dev>
References: <556086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556086#issuecomment-5410073221
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me.  I haven't done any in-depth review and my *-darwin knowledge is limited, so further reviews certainly are welcome.  (merging will help with testing soon via binaries)

~In particular, I have my fingers crossed for x86_64-darwin.~ All hash-changing changes are conditional on aarch64-darwin.
