From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkkc: drop
Date: Thu, 23 Oct 2025 10:41:48 +0000
Message-ID: <437721.rc2454687478@nixpkgs.nixlore.dev>
In-Reply-To: <437721.patch.689bb003be33@nixpkgs.nixlore.dev>
References: <437721@nixpkgs.nixlore.dev> <437721.patch.689bb003be33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437721#discussion_r2454687478
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

We can't add the alias here, because a nixos module just reads all attrs here for options. I'll just drop the alias.
