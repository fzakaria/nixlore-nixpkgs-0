From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.extendDerivation: Add fast path for common outputs case
Date: Sun, 14 Jun 2026 15:44:27 +0000
Message-ID: <531682.c4702243096@nixpkgs.nixlore.dev>
In-Reply-To: <531682@nixpkgs.nixlore.dev>
References: <531682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531682#issuecomment-4702243096
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/520652 as well (assume you probably did). Honestly, I think we should primarily focus on stopping use of extendDerivation in favor of a function that calls derivationStrict directly (see https://github.com/NixOS/nixpkgs/issues/522442). I have a branch I've been working on today that uses this to great effect.
