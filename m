From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Sat, 06 Sep 2025 19:11:06 +0000
Message-ID: <440271.c3263062842@nixpkgs.nixlore.dev>
In-Reply-To: <440271@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#issuecomment-3263062842
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I meant the LLVM drops.

Okay, I assumed they were tied to some rebuild.

> But I don’t think the `subopt` change should affect dropping 8.10? It only affects the 9.0.2 bindist.

If 8.10.7 is removed, 9.0.2 gets a little more responsibility, but without the LLVM changes it doesn't matter of course.
