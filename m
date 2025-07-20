From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-papirus-folders: 0-unstable-2023-08-02 -> 0-unstable-2024-08-06
Date: Sun, 20 Jul 2025 20:06:23 +0000
Message-ID: <426978.rc2217940186@nixpkgs.nixlore.dev>
In-Reply-To: <426978.rc2217921935@nixpkgs.nixlore.dev>
References: <426978@nixpkgs.nixlore.dev> <426978.rc2217921935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426978#discussion_r2217940186
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix b/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix

If those amendments are fixes for one of the other commits in the PR, then yes you'd squash them.

If it is a logically distinct change, then it's better not to squash. e.g. one commit has a fix for a pre-existing issue in the package and another commit updates to a new version.
