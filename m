From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-matter-server: 8.1.1 -> 8.1.2
Date: Wed, 17 Dec 2025 23:47:33 +0000
Message-ID: <471313.c3667616453@nixpkgs.nixlore.dev>
In-Reply-To: <471313@nixpkgs.nixlore.dev>
References: <471313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471313#issuecomment-3667616453
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I/we should find a way to allow new certificates to be downloaded at runtime if needed before closing that issue. I might be able to do so by adding rules to copy the PAA certificates to a tmpdir when starting the systemd service and restoring the removed code paths that disable cert fetching (which failed due to the /nix/store being read-only).
