From: "iamppborah" <iamppborah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: herdr-desktop at 0.1.9
Date: Sun, 01 Nov 2026 09:47:15 +0000
Message-ID: <580925.c6556317361@nixpkgs.nixlore.dev>
In-Reply-To: <580925@nixpkgs.nixlore.dev>
References: <580925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580925#issuecomment-6556317361
X-GitHub-Login: iamppborah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks for the PR. Looking at it, I see a lot of worthwhile additions, but at the same time I don't actually understand most of it, so I don't feel comfortable merging it. Instead, I propose we close this PR and use your original PR instead, since it seems much more thorough. Thoughts, @tophcodes, @recutita, @iamppborah?
> 
> That's fine by me. I'll update #581031 to the state of [Munksgaard#1](https://github.com/Munksgaard/nixpkgs/pull/1), since that already includes your changes. You'll be a maintainer of both packages and a co-author on both commits.
> 
> For Darwin there is [tophcodes/nixpkgs@4d7cc4a](https://github.com/tophcodes/nixpkgs/commit/4d7cc4a0ffa4fbd3c53e83a603672797f33ea72d). It adds `cctools` for Apple's `libtool`, an app bundle, and [zed-industries/zed#65186](https://github.com/zed-industries/zed/pull/65186) as a patch, which fixes a crash on closing a window on Macs with a Touch Bar. An earlier version of these tweaks built and ran without issues on my Intel Mac against nixos-26.05. On top of [Munksgaard#1](https://github.com/Munksgaard/nixpkgs/pull/1) the build currently fails: It sets `bundle_compiler_rt = false` for libghostty-vt, and Ghostty's `libsystem_override.sh` then finds no `compiler_rt.o` in the archive.
> 
> That commit is AI-generated and I haven't reviewed it yet; I'll get to that tonight. If you want to look at it before then, go ahead.
> 
> @iamppborah, could you send me your patch, as a PR to my branch or posted here? It probably solves the `compiler_rt` issue already. I'll fold it into the Darwin commit and add you as a co-author, and then it would be great if you could check the result on aarch64-darwin.
> 
> Drafted with Claude Code (Claude Opus 5.5) and reviewed by me.

Sure @tophcodes!
It seems like you have already added my changes.
I will verify the installation on aarch64-darwin.
Sharing rest of the updates under your PR.
