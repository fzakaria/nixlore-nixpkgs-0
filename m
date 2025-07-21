From: "xyzst" <xyzst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs/zsh/zsh-syntax-highlighting: not guaranteed to be sourced last in .zshrc
Date: Mon, 21 Jul 2025 15:41:09 +0000
Message-ID: <427051.c3097291367@nixpkgs.nixlore.dev>
In-Reply-To: <427051@nixpkgs.nixlore.dev>
References: <427051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427051#issuecomment-3097291367
X-GitHub-Login: xyzst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @heisferOn Jul 21, 2025, at 09:26, Heisfer ***@***.***> wrote:﻿heisfer left a comment (NixOS/nixpkgs#427051)
NixOS module sets values to /etc/zshrc. On linux side it looks ok. I don't know how to access nixos modules in nix-darwin unless you're using home-manager?I realized this is in fact a home-manager issue, and I raised issue with wrong group/repository. May have written this issue in haste last night 😅.Will close this out and re-raise in `home-manager` when I get home.

—Reply to this email directly, view it on GitHub, or unsubscribe.You are receiving this because you authored the thread.Message ID: ***@***.***>
