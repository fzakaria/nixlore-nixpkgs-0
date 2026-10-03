From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rxvt-unicode: fix build
Date: Sat, 03 Oct 2026 04:44:29 +0000
Message-ID: <568978.r5399032105@nixpkgs.nixlore.dev>
In-Reply-To: <568978@nixpkgs.nixlore.dev>
References: <568978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568978#pullrequestreview-5399032105
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm this fixes the build for me. 

As for patching, I wonder if it makes more sense to rename rxvt's lerp() template to make it unambiguous, or switch to std::lerp().

Any idea how long it would take upstream to patch for gcc16? Are they aware this problem is not unique to Gentoo? I was just checking the [FAQ](http://pod.tst.eu/http://cvs.schmorp.de/rxvt-unicode/doc/rxvt.7.pod) wondering what toolchains they support, and I came across

> For these reasons, it is impossible to support rxvt-unicode on Gentoo. Problems appearing on Gentoo systems will usually simply be ignored unless they can be reproduced on non-Gentoo systems.

Reviewed-by: aij <aij@users.noreply.github.com>
