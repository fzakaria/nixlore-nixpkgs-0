From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-syntax-shakespeare: init at 0-unstable-2018-06-25
Date: Sat, 21 Mar 2026 20:55:40 +0000
Message-ID: <501984.c4104384194@nixpkgs.nixlore.dev>
In-Reply-To: <501984@nixpkgs.nixlore.dev>
References: <501984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501984#issuecomment-4104384194
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mrcjkb Vim plugins are not built by hydra, and as a side effect, they are not caught in "changed packages" during eval. See also https://github.com/NixOS/nixpkgs/pull/377508
