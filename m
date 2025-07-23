From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gradio-client: 0.10.1 -> 0.11.0 python3Packages.gradio: 5.29.0 -> 5.38.1
Date: Wed, 23 Jul 2025 22:30:02 +0000
Message-ID: <427872.c3110690105@nixpkgs.nixlore.dev>
In-Reply-To: <427872@nixpkgs.nixlore.dev>
References: <427872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427872#issuecomment-3110690105
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> these files were formatted with `nix-shell -p nixfmt-rfc-style --run "nixfmt 'pkgs/development/python-modules/gradio/default.nix'"` I've also run "trim trailing whitespace" just to be sure.
> 
> Yet they're still failing. Would you take a look, please?

The correct method is `nix-shell --run treefmt`
