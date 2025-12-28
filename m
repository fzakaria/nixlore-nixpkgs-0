From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gparted: add full variant
Date: Sun, 28 Dec 2025 16:36:56 +0000
Message-ID: <474460.rc2649802329@nixpkgs.nixlore.dev>
In-Reply-To: <474460@nixpkgs.nixlore.dev>
References: <474460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474460#discussion_r2649802329
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gparted-full/package.nix b/pkgs/by-name/gp/gparted-full/package.nix

Just add an entry in `all-packages.nix`: `gparted-full = gparted.override { withAllTools = true; };`
