From: "dinckelman" <dinckelman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: macOS 27 Golden Gate permissions issues
Date: Thu, 03 Sep 2026 12:20:26 +0000
Message-ID: <559515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559515
X-GitHub-Login: dinckelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A change within the macOS 27 developer preview cycle has affected how permissions are handled for sandboxed environments, and the data folders created by several apps. A [write-up](https://wojciechregula.blog/post/golden-gate-appdata-protection/) to understand the root of the issue is available through the hyperlink.

As a follow-up for the discussion with @booxter, a list of known issues, or patches where available:

- [x] `firefox` #556611 + https://github.com/nix-community/home-manager/pull/9852
- [x] `discord` Nixpkgs package unaffected, third-party home-manager fix implemented https://github.com/4evy/nixcord/commit/f27f78ed9894c75868d5a09a43c998ec05da331d
- [x] `google-chrome`  Nixpkgs package unaffected
- [x] `brave` #541861 #560971

Affected upstream with no nixpkgs packages available for the platform, hence marked as completed
- [x] `wasabiwallet` 
- [x] `exodus`
- [x] `ledger-live-desktop`

Worth noting that this is not a comprehensive list, and will likely require additional testing from users running the Public Preview builds of macOS 27 Golden Gate

---
GitHub: https://github.com/NixOS/nixpkgs/issues/559515
