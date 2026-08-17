From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs31: 31.0.91 -> 31.1-rc1
Date: Mon, 17 Aug 2026 22:25:32 +0000
Message-ID: <553685.c5320973551@nixpkgs.nixlore.dev>
In-Reply-To: <553685@nixpkgs.nixlore.dev>
References: <553685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553685#issuecomment-5320973551
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you run the `withPackages`, such as `emacs31.tests.withPackages`?

On it.

> Since you have ticked "Tested basic functionality of all binary files", presumably you already have Emacs 31 built locally.

I had it built locally. But since I am a neat freak ;-P, I had garbage-colleted after rebooting. I’ll post the result as soon as it is done.

I tested running Doom Emacs with my usual config, everything worked nicely, although upon startup, it prompted me to download the tree-sitter grammar for Nix. ~~We might have to bump the tree-sitter grammar package again…~~

**EDIT**: PEBKAC issue.
