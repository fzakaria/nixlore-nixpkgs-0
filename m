From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-post-build-hook-queue: init at 1.1.0
Date: Mon, 16 Feb 2026 05:49:58 +0000
Message-ID: <490792.c3906576970@nixpkgs.nixlore.dev>
In-Reply-To: <490792@nixpkgs.nixlore.dev>
References: <490792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490792#issuecomment-3906576970
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If DynamicUser = true works, it would allow for the elimination of the entire user and group configuration, as systemd would then dynamically allocate the user and group.
