From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Mon, 14 Jul 2025 16:23:55 +0000
Message-ID: <425068.rc2205327324@nixpkgs.nixlore.dev>
In-Reply-To: <425068.patch.d1a4769b38ba@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev> <425068.patch.d1a4769b38ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#discussion_r2205327324
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-tree/package.nix b/pkgs/by-name/ni/nixfmt-tree/package.nix

We also need to update `meta.longDescription` in this file.

Maybe there are other places treewide that still refer to `nixfmt-rfc-style` in comments, strings, docs, etc?
