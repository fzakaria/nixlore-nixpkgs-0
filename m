From: "LazyStability" <LazyStability@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Passage: Add plugin passthru
Date: Mon, 06 Jul 2026 07:08:35 +0000
Message-ID: <524417.c4890036311@nixpkgs.nixlore.dev>
In-Reply-To: <524417@nixpkgs.nixlore.dev>
References: <524417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524417#issuecomment-4890036311
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my opinion (and I've done a lot of weird things with overrides), if you can achieve what you want by reading the source and writing .override/.overrideDerivation, that is good UX.

It certainly is in line with the rest of the nix UX. Reading the source code is at this point still the only way to get something done reliably. I wouldn't call that good UX. 

Overrides in particular are in my opinion one of the more powerful reasons for nix usage in general, yet most intermediate users don't use or even know about them. Exposing the override options in something like search.nixos.org or in an lsp seems a powerful future option and is similar to how I usually work with overrides, which is essentially a normal function call in any other programming language.

I look at the function arguments and provided I can reason about the possible values of a given argument, which in this case I do, change it to whatever value I'd like to use. I don't read the entire function body first.

Ultimately it is your prerogative as the maintainer to judge whether or not to include that commit. I will drop it if you say so.

What about the rest of the changes? From what I have seen packages rarely get changed from being pinned to their versions back to an unstable version, yet for pass-otp the last release was November 2018 and the [maintainer recently called for new one](https://github.com/tadfisher/pass-otp/issues/217). 

Otherwise I will go ahead and look to create patches for the other pass extensions nixos has packaged, include them in this pr and try to get them merged upstream.
