From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: revert throw
Date: Sat, 01 Nov 2025 18:10:41 +0000
Message-ID: <457521.rc2483821830@nixpkgs.nixlore.dev>
In-Reply-To: <457521.patch.e6112d24d0fc@nixpkgs.nixlore.dev>
References: <457521@nixpkgs.nixlore.dev> <457521.patch.e6112d24d0fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457521#discussion_r2483821830
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

If we have to choose one, I slightly prefer removing `emacsPackages` from search.nixos.org over undeprecating `emacsPackages` as I said in #437197.  But I am also fine with undeprecating `emacsPackages`.  WDYT? cc @adisbladis  @AndersonTorres  @panchoh
