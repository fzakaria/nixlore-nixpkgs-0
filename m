From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: bump default version to latest stable release 31.1
Date: Thu, 27 Aug 2026 05:28:58 +0000
Message-ID: <556299.c5434785963@nixpkgs.nixlore.dev>
In-Reply-To: <556299@nixpkgs.nixlore.dev>
References: <556299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556299#issuecomment-5434785963
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> emacs-swift-mode-20260801.1244.drv

That may be the same thing I found in https://github.com/marienz/nix-doom-emacs-unstraightened/issues/141. I think it's a bug in Emacs (which I've just reported as https://debbugs.gnu.org/cgi/bugreport.cgi?bug=81717). It can be worked around in swift-mode: I sent that upstream as https://github.com/swift-emacs/swift-mode/pull/204 (depending on upstream's response you might want to apply that patch in nixpkgs).

(At first glance the bug is not new in Emacs 31, but I think it's an out-of-bounds read that for some reason fairly consistently crashes Emacs 31 but not Emacs 30.)
