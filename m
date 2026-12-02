From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.11] ghc: 9.12.5-rc4 -> 9.12.5-rc5
Date: Wed, 02 Dec 2026 07:37:50 +0000
Message-ID: <596158.r6146511565@nixpkgs.nixlore.dev>
In-Reply-To: <596158@nixpkgs.nixlore.dev>
References: <596158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596158#pullrequestreview-6146511565
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Presumably wise to wait until #591265 has been tested a bit.

Latest hydra run has no new build failures: https://hydra.nixos.org/eval/1832218. The run before was after merging the stackage/hackage update, so this run was mostly only the new compiler (and a few other commits).

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
