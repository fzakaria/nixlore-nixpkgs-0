From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellij-unwrapped: make web server optional
Date: Sun, 16 Aug 2026 12:03:18 +0000
Message-ID: <552794.c5307335103@nixpkgs.nixlore.dev>
In-Reply-To: <552794@nixpkgs.nixlore.dev>
References: <552794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552794#issuecomment-5307335103
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @matthiasbeyer I could see that being useful; it would resolve #436559.
> 
> * What happens if both `pkgs.zellij` and `pkgs.zellij-no-web` are installed at the same time?

Wouldn't `nix-env` handle it at run-time, and issue an error about both derivations installing similar named files in the same profile ?

> * Should that be a separate PR, or added to this one?

Unless you want to handle [it the priority way](https://nixos.org/manual/nixpkgs/unstable/#var-meta-priority) for some reason that you think both derivations installed in the same profile, I don't think it's needed.
