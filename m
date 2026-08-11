From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgs.releaseTools.debBuild`: Debian and Ubuntu images do not build
Date: Tue, 11 Aug 2026 11:38:23 +0000
Message-ID: <433008.c5252650386@nixpkgs.nixlore.dev>
In-Reply-To: <433008@nixpkgs.nixlore.dev>
References: <433008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433008#issuecomment-5252650386
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same error. If I remove the lines with `mkdir` and `cat` in https://github.com/NixOS/nixpkgs/blob/d3c727a4352b239081d97f55882d534e3c390ef8/pkgs/build-support/release/functions.sh and add `true` (so the `propagateImageName()` function isn't empty), I get a bit further.
