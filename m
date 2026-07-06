From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] neovim-unwrapped: 0.12.3 -> 0.12.4
Date: Mon, 06 Jul 2026 19:43:03 +0000
Message-ID: <539017.c4896933243@nixpkgs.nixlore.dev>
In-Reply-To: <539017@nixpkgs.nixlore.dev>
References: <539017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539017#issuecomment-4896933243
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- nvimpager & grug-far-nvim appear to be flaky
- I don't know what's up with vimacs on darwin. It shouldn't depend on Neovim, afaict (unless it's trying to do the require check hook for some reason?) @NixOS/neovim any ideas?
