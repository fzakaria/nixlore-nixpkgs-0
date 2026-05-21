From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui-beta: 8.12.12-43.BETA -> 8.12.22-15.BETA
Date: Thu, 21 May 2026 22:19:20 +0000
Message-ID: <522803.c4513229068@nixpkgs.nixlore.dev>
In-Reply-To: <522803@nixpkgs.nixlore.dev>
References: <522803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522803#issuecomment-4513229068
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well `nix run nixpkgs#nixpkgs-review -- pr 522803 --eval local --systems 'x86_64-linux aarch64-linux aarch64-darwin' --post-result` with local eval on a machine that has binfmt-misc for aarch64, failed while its `wip` variant with the same set of systems succeeded. :shrug: 

I'll wait for @khaneliman to run his nixpkgs-review.
