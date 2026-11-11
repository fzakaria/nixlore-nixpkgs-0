From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_sfcgal,python3Packages.pysfcgal:_2.2.0_?= =?utf-8?q?=E2=86=92_2.3.0?=
Date: Wed, 11 Nov 2026 12:31:06 +0000
Message-ID: <533665.c6795871822@nixpkgs.nixlore.dev>
In-Reply-To: <533665@nixpkgs.nixlore.dev>
References: <533665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533665#issuecomment-6795871822
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let's wait for branch off so that 26.11 will not have it as broken for darwin users, and then we can mark as broken on darwin before merging this.

The problem is that sfcgal is [currently broken](https://hydra.nixos.org/job/nixpkgs/unstable/sfcgal.x86_64-linux) on unstable. I've opened [an issue upstream](https://gitlab.com/sfcgal/pysfcgal/-/work_items/43), but in the meantime, merging this is the least bad imo.
