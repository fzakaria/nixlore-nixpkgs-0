From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: fix in combination with __structuredAttrs
Date: Thu, 07 Aug 2025 17:58:43 +0000
Message-ID: <428430.c3165204877@nixpkgs.nixlore.dev>
In-Reply-To: <428430@nixpkgs.nixlore.dev>
References: <428430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428430#issuecomment-3165204877
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `libpq` indeed is `NIX_CFLAGS_LINK` after all, as that's the only difference I can see in `nix-diff`.
