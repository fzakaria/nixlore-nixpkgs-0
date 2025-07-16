From: "jortgies" <jortgies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halloy: 2025.2 -> 2025.6
Date: Wed, 16 Jul 2025 14:24:12 +0000
Message-ID: <425788.c3078844238@nixpkgs.nixlore.dev>
In-Reply-To: <425788@nixpkgs.nixlore.dev>
References: <425788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425788#issuecomment-3078844238
X-GitHub-Login: jortgies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make sense to configure automatic updates for the future while we are at it?

Sure!
> 
> This should be as easy as adding `passthru.updateScript = nix-update-script { };` to the derivation

This is already present [at line 110](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ha/halloy/package.nix#L110) in the package.nix, so I am not sure how to proceed here.
