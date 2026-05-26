From: "5UP4F15H" <seanludo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/luks: use --key-file to avoid null-byte truncation in passphrase files
Date: Tue, 26 May 2026 06:07:57 +0000
Message-ID: <524327.patch.0b18bc01ef6e@nixpkgs.nixlore.dev>
In-Reply-To: <524327@nixpkgs.nixlore.dev>
References: <524327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524327/commits/0b18bc01ef6ea40f2e32a439b892f4d7d6865473
X-GitHub-Login: 5UP4F15H
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/524320
---
[nixlore: this commit changes 52615 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/0b18bc01ef6ea40f2e32a439b892f4d7d6865473.patch
