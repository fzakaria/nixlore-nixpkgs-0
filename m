From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim-unwrapped: fails to launch on aarch64-linux
Date: Mon, 20 Apr 2026 21:26:42 +0000
Message-ID: <511755.c4284394547@nixpkgs.nixlore.dev>
In-Reply-To: <511755@nixpkgs.nixlore.dev>
References: <511755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511755#issuecomment-4284394547
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, termux? So you are on Android?

I see two files have leaked into your environment:
- /etc/profiles/per-user/nix-on-droid/share/nvim/site/plugin/fzf.vim
- /data/data/com.termux.nix/files/home/.nix-profile/share/nvim/site/plugin/fzf.vim

Can you try removing them?
