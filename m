From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.telescope-nvim: add plenary-nvim dependency
Date: Sat, 21 Feb 2026 22:25:34 +0000
Message-ID: <492746.c3939607716@nixpkgs.nixlore.dev>
In-Reply-To: <492746@nixpkgs.nixlore.dev>
References: <492746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492746#issuecomment-3939607716
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage this isn't how we should fix this (see https://github.com/NixOS/nixpkgs/pull/492746#issuecomment-3938713289).

If there's an issue with the dependency not being resolved in a home-manager configuration, then we should determine why that's not happening and fix it properly.

___

@craigfurman 

> After a recent nixpkgs bump, my home-manager-configured
neovim's telescope started complaining that it couldn't find plenary
modules. 

Could you please bisect where the issue started occurring for you?
