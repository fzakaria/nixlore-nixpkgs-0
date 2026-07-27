From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: add MODULE_DECOMPRESS to common-config.nix
Date: Mon, 27 Jul 2026 18:07:07 +0000
Message-ID: <546157.c5094997159@nixpkgs.nixlore.dev>
In-Reply-To: <546157@nixpkgs.nixlore.dev>
References: <546157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546157#issuecomment-5094997159
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then what do we gain by moving this into kernel space? My intuition is "more attack surface", but I might be missing something.

It makes the nixpkgs stock kernel more usable in diverse environments that may not have these libraries available. It also makes it possible to ship a kmod derivation without any compression libraries.
