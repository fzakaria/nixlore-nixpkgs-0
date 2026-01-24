From: "blurgyy" <blurgyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfp: fix cuda stdenv
Date: Sat, 24 Jan 2026 03:05:05 +0000
Message-ID: <482987.c3793621406@nixpkgs.nixlore.dev>
In-Reply-To: <482987@nixpkgs.nixlore.dev>
References: <482987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482987#issuecomment-3793621406
X-GitHub-Login: blurgyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this suitable for backport? As in, is this also a problem with 25.11, and would this fix it?

I think this fix should have been applied a long time ago. While the explicit breakage is specific to GCC 15 (as noted by mio), the package definition in 25.11 is technically incorrect even if it currently compiles. For that reason, I would suggest a backport.
