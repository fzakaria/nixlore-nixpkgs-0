From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_matrix-continuwuity_0.5.0-rc.6_=E2=86=92_0.?= =?utf-8?q?5.0-rc.7?=
Date: Wed, 13 Aug 2025 11:22:36 +0000
Message-ID: <433356.c3183399805@nixpkgs.nixlore.dev>
In-Reply-To: <433356@nixpkgs.nixlore.dev>
References: <433356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433356#issuecomment-3183399805
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also noticed that it's currently using the wrong rocksdb, which has caused issues for me (I've had to switch to [continuwuity's fork](https://forgejo.ellis.link/continuwuation/continuwuity/src/branch/main/flake.nix#L19-L22) to fix a hang on startup).
