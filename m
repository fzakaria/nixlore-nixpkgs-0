From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell/generic-builder: __structuredAttrs breaks configureFlags for extra-{include,lib,framework}-dirs
Date: Wed, 28 Jan 2026 14:03:56 +0000
Message-ID: <427273.c3811503115@nixpkgs.nixlore.dev>
In-Reply-To: <427273@nixpkgs.nixlore.dev>
References: <427273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427273#issuecomment-3811503115
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Work towards fixing this: https://github.com/NixOS/nixpkgs/pull/473813 , at least in terms of flags.

~I don't know how `cabal2nix` interacts with this or the environment variables.~
Also: https://github.com/NixOS/nixpkgs/pull/484750
