From: "lxp" <lxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/environment.memoryAllocator.provider: Building with scudo is broken
Date: Sun, 31 Aug 2025 00:02:27 +0000
Message-ID: <437368.c3239615986@nixpkgs.nixlore.dev>
In-Reply-To: <437368@nixpkgs.nixlore.dev>
References: <437368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437368#issuecomment-3239615986
X-GitHub-Login: lxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be related to commit https://github.com/NixOS/nixpkgs/commit/01e8f570c67955ab92be0ef352066f16b63940f2 of PR https://github.com/NixOS/nixpkgs/pull/434642, since reverting this commit seems to fix the problem for me.
However, I would prefer a way forward instead of backwards.
