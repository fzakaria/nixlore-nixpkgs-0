From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pcp:_init_at_7.1.1-unstable-2026-03-01,_nixos/p?= =?utf-8?q?cp:_init_module,_nixos=E2=80=A6?=
Date: Sat, 28 Mar 2026 23:24:23 +0000
Message-ID: <495646.c4149006513@nixpkgs.nixlore.dev>
In-Reply-To: <495646@nixpkgs.nixlore.dev>
References: <495646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495646#issuecomment-4149006513
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Apologies for the delay on this one. Just pushed an update:

- Bumped to latest upstream commit (fd1045aa, 2026-03-28)
- Rebased onto current master
- Fixed alphabetical ordering of pcp.nix in module-list.nix (was causing treefmt CI failure)
- Squashed into a single clean commit
- Build verified on x86_64-linux

Ready for review again — thanks for your patience!
