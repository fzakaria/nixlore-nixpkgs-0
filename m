From: "Andrey Kuznetsov" <fear@loathing.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add claudia-statusline package
Date: Tue, 21 Oct 2025 18:54:04 +0000
Message-ID: <454296.patch.7572c1a91f7e@nixpkgs.nixlore.dev>
In-Reply-To: <454296@nixpkgs.nixlore.dev>
References: <454296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454296/commits/7572c1a91f7e7cb469cf31edddd5eea7546a7ab4
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds claudia-statusline v2.16.0, an intelligent statusline
generator with Git integration for Claude Code.

The package uses importCargoLock to handle the v4 Cargo.lock format
and includes patches to remove features requiring newer Cargo versions.
---
[nixlore: this commit changes 49439 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/7572c1a91f7e7cb469cf31edddd5eea7546a7ab4.patch
