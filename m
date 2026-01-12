From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Mon, 12 Jan 2026 22:08:06 +0000
Message-ID: <473846.c3740742304@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3740742304
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to run the script, but it's now been stuck for > 48h on

```
2026-01-10T10:02:23.365107Z  INFO srcbot::commands: $ nix-instantiate --eval --expr with import /tmp/nix-shell.UY7mR2/.tmp02Gc8W/pr { system = "x86_64-linux"; }; jetbrains.pycharm-community-src.src.outPath
2026-01-10T10:02:24.367006Z  INFO srcbot::commands: $ nix --extra-experimental-features nix-command path-info --json /nix/store/h7liaqkgcrchqhzg1qc7zj3yr3gwjm3x-pycharm-oss-2025.3.1.tar.gz
2026-01-10T10:02:24.396945Z  INFO srcbot::nix: jetbrains.pycharm-community-src.src was from cache, verifying with --check...
2026-01-10T10:11:33.248254Z  INFO srcbot::full_eval: Checking if jetbrains.idea-community.src is a false positive (building against base)...
2026-01-10T10:11:33.248272Z  INFO srcbot::nix: Building jetbrains.idea-community.src (cache-friendly mode)
2026-01-10T10:11:33.248278Z  INFO srcbot::commands: $ nix-instantiate --eval --expr with import /tmp/nix-shell.UY7mR2/.tmp02Gc8W/base { system = "x86_64-linux"; }; jetbrains.idea-community.src.outPath
2026-01-10T10:11:36.089147Z  INFO srcbot::commands: $ nix-instantiate --eval --expr with import /tmp/nix-shell.UY7mR2/.tmp02Gc8W/base { system = "x86_64-linux"; }; jetbrains.idea-community.src.outPath
2026-01-10T10:11:37.287775Z  INFO srcbot::nix: jetbrains.idea-community.src already existed in store, verifying with --check...
```
