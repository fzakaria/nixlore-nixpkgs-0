From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.mkTclDerivation: move TCLSH into env
Date: Wed, 18 Feb 2026 22:48:16 +0000
Message-ID: <488683.c3923610385@nixpkgs.nixlore.dev>
In-Reply-To: <488683@nixpkgs.nixlore.dev>
References: <488683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488683#issuecomment-3923610385
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that `env.TCLSH` in `mkTclDerivation` clobbers `expat`'s `env.NIX_CFLAGS_COMPILE = ...`.
