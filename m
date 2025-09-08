From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc{924,963,984}Binary: use `broken` for NCG check
Date: Mon, 08 Sep 2025 00:06:53 +0000
Message-ID: <441069.r3194666442@nixpkgs.nixlore.dev>
In-Reply-To: <441069@nixpkgs.nixlore.dev>
References: <441069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441069#pullrequestreview-3194666442
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Anecdote: In https://github.com/loongson-community/nixpkgs/commit/0d111ea822430116bfcc194c7dd2ac1cfec76c98, @darkyzhou added LoongArch support for GHC 9.8 by bootstrapping from Debian binaries (while LoongArch only has NCG backend support in 9.14+). I assume we'll remove the broken condition downstream during the next loong-testing branch rebase, but it's been a while since the last rebase, anyway.

Reviewed-by: wegank <wegank@users.noreply.github.com>
