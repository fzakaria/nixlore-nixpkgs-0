From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs/zsh/zsh-syntax-highlighting: not guaranteed to be sourced last in .zshrc
Date: Mon, 21 Jul 2025 14:26:29 +0000
Message-ID: <427051.c3097014461@nixpkgs.nixlore.dev>
In-Reply-To: <427051@nixpkgs.nixlore.dev>
References: <427051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427051#issuecomment-3097014461
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS module sets values to /etc/zshrc. On linux side it looks ok. I don't know how to access nixos modules in nix-darwin unless you're using home-manager options?
If zsh is manager by home-manager then you should rise issue at https://github.com/nix-community/home-manager
