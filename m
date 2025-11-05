From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.project-nvim: switched from ahmedkhalf/project.nvim to DrKJeff16/project.nvim due to same-name collision
Date: Wed, 05 Nov 2025 22:12:46 +0000
Message-ID: <452970.c3493771860@nixpkgs.nixlore.dev>
In-Reply-To: <452970@nixpkgs.nixlore.dev>
References: <452970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452970#issuecomment-3493771860
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As OP mentioned, those are unrelated projects, and we cannot just switch to another version without breaking the user's config
> 
> https://github.com/DrKJeff16/project.nvim https://github.com/ahmedkhalf/project.nvim

ahmedkhalf/project.nvim [is triggering deprecation warnings and hasn't been touched in over 2 years](https://github.com/ahmedkhalf/project.nvim/issues/182).
I think it's pretty safe to assume that all project.nvim users' configs will break with the Neovim 0.12 release anyway.

LazyVim will most likely [remove project.nvim in favour of the snacks.nvim alternative in the next release](https://github.com/LazyVim/LazyVim/issues/5976#issuecomment-2815622297).
