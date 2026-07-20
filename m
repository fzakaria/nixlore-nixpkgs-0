From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx: 0.31.2 -> 0.32.0
Date: Mon, 20 Jul 2026 23:00:26 +0000
Message-ID: <543261.rc3618095780@nixpkgs.nixlore.dev>
In-Reply-To: <543261.patch.33762cf880b0@nixpkgs.nixlore.dev>
References: <543261@nixpkgs.nixlore.dev> <543261.patch.33762cf880b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543261#discussion_r3618095780
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix

psutil is no longer a test dependency in 0.32.0; remove
