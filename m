From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] runc: fix cross-compilation
Date: Fri, 12 Sep 2025 14:01:15 +0000
Message-ID: <442372.c3285415705@nixpkgs.nixlore.dev>
In-Reply-To: <442372@nixpkgs.nixlore.dev>
References: <442372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442372#issuecomment-3285415705
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would take the opportunity to also switch to `finalAttrs` pattern (to get rid of `rec`) and replace `makeWrapper` with `makeBinaryWrapper`. This can be done in 2 different commits.
