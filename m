From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/pinned:update
Date: Thu, 15 Jan 2026 14:06:49 +0000
Message-ID: <480141.rc2694533049@nixpkgs.nixlore.dev>
In-Reply-To: <480141.patch.28096cc5e3d8@nixpkgs.nixlore.dev>
References: <480141@nixpkgs.nixlore.dev> <480141.patch.28096cc5e3d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480141#discussion_r2694533049
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix

`nixos-containers` and its reverse dependencies (`extra-container`) get rebuilt because they depend on `pkgs.path + "/lib"`:
https://github.com/NixOS/nixpkgs/blob/1412caf7bf9e660f2f962917c14b1ea1c3bc695e/pkgs/by-name/ni/nixos-container/package.nix#L24
