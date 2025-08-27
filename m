From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMix: support for MIX_TARGET
Date: Wed, 27 Aug 2025 21:19:55 +0000
Message-ID: <437325.c3229774772@nixpkgs.nixlore.dev>
In-Reply-To: <437325@nixpkgs.nixlore.dev>
References: <437325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437325#issuecomment-3229774772
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on figuring out nixpkgs-review now.

I don't see any reference to Mix's `_build` directory in buildRebar3, so as far as I can tell there should be no impact but I must admit I'm not very familiar with rebar.  Maybe the root of your question was related to cross compilation with rebar?  It's confusingly named, but the MIX_TARGET variable is orthogonal to that.
