From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: 0.51.0 -> 0.52.0
Date: Wed, 02 Sep 2026 11:47:24 +0000
Message-ID: <558874.r5089172344@nixpkgs.nixlore.dev>
In-Reply-To: <558874@nixpkgs.nixlore.dev>
References: <558874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558874#pullrequestreview-5089172344
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Build and run by `nix build --impure --expr 'with (builtins.getFlake "<path-to-nixpkgs>").legacyPackages.x86_64-linux; emacs.pkgs.withPackages (p: [ p.ghostel ])'`

Reviewed-by: Vonfry <Vonfry@users.noreply.github.com>
