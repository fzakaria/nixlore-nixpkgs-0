From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.telescope-nvim: add plenary-nvim dependency
Date: Sat, 21 Feb 2026 13:39:35 +0000
Message-ID: <492746.c3938794845@nixpkgs.nixlore.dev>
In-Reply-To: <492746@nixpkgs.nixlore.dev>
References: <492746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492746#issuecomment-3938794845
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh right, I should probably have explained exactly why I think something might be needed! After a recent nixpkgs bump, my home-manager-configured neovim's telescope started complaining that it couldn't find plenary modules. Applying this identical override in my overlay fixes the issue.

@teto since you're active in home-manager, do you have an idea what could be causing this?
