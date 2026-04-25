From: "ar-at-localhost" <ar-at-localhost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.yalms: init at 0.0.2
Date: Sat, 25 Apr 2026 17:09:49 +0000
Message-ID: <512253.c4320137857@nixpkgs.nixlore.dev>
In-Reply-To: <512253@nixpkgs.nixlore.dev>
References: <512253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512253#issuecomment-4320137857
X-GitHub-Login: ar-at-localhost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sry I arrive late in reviewing process: with much work on  review and packaging but I worry this software might not fulfill the conditions required to be in nixpkgs (yet):
> https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package , namely the popularity aspect. 
> I notice you already expose the lua package as a flake so it is already "easy" to consume (if you use flakes, else one ca use flake-compat :) ) for users. If you have trouble using your lua package out of tree let us know and we can improve the doc.

Hi, @teto . Thanks for the review. Actually I'm happy with flake already but my point of packaging is scaffolding yet. What I eventually want is to make it to NixVim, but I wanted to avoid hack of manual packaging inside module (that might be rejected either).

I would like to stick to policy even if that could result in PR close -- unless policy itself tolerate it. The package is to grow, like soon I'm adding 3 plugins to the repo (one of them in 90% on the way). The source of these module is my personal project (which is far more complicated to document at this stage), so I want to modularize it, in order to he more focused on core, rather than plugins. See it if you would like: [Vnix - Wezterm blend with Nix and Nixvim](https://github.com/ar-at-localhost/vnix).
