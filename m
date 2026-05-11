From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg_25_experimental: init at 2.5.24
Date: Mon, 11 May 2026 21:52:51 +0000
Message-ID: <515601.c4425477335@nixpkgs.nixlore.dev>
In-Reply-To: <515601@nixpkgs.nixlore.dev>
References: <515601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515601#issuecomment-4425477335
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @dstremur, yes this looks pretty good. Thanks for doing this.

I also believe it would fit better in `nixpkgs/pkgs/tools/security/gnupg/25.nix`, a "workaround" could be to support the same conditional pinentry as the `gnupg24` one?

Cc: @emilazy
