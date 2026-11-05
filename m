From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] lumen: fix build by adding system libs
Date: Thu, 05 Nov 2026 15:53:07 +0000
Message-ID: <583644.rc4482702011@nixpkgs.nixlore.dev>
In-Reply-To: <583644.patch.e7e407330158@nixpkgs.nixlore.dev>
References: <583644@nixpkgs.nixlore.dev> <583644.patch.e7e407330158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583644#discussion_r4482702011
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lumen/package.nix b/pkgs/by-name/lu/lumen/package.nix

want to drop these lines because they're now redundant with the cargo setup hook? (if not, that's fine, someone should probably just treewide this at some point)
