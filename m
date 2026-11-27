From: "DarkGuibrine" <me@darkgui.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] keyguard: 2.3.4 -> 3.10.0
Date: Fri, 27 Nov 2026 11:59:34 +0000
Message-ID: <594072.patch.d9d06c584fc6@nixpkgs.nixlore.dev>
In-Reply-To: <594072@nixpkgs.nixlore.dev>
References: <594072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594072/commits/d9d06c584fc6e864c4bbd7589b0a6795247c8f2f
X-GitHub-Login: DarkGuibrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/AChep/keyguard-app/releases/tag/r20261127
Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 .../0001-scope-compose-maven-repository.patch |    17 +
 .../keyguard/0002-disable-compose-aot.patch   |    14 +
 pkgs/by-name/ke/keyguard/deps.json            | 10133 +++++++++++-----
 pkgs/by-name/ke/keyguard/package.nix          |   155 +-
 4 files changed, 7566 insertions(+), 2753 deletions(-)
 create mode 100644 pkgs/by-name/ke/keyguard/0001-scope-compose-maven-repository.patch
 create mode 100644 pkgs/by-name/ke/keyguard/0002-disable-compose-aot.patch

[nixlore: this patch is 588310 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ke/keyguard/0001-scope-compose-maven-repository.patch b/pkgs/by-name/ke/keyguard/0001-scope-compose-maven-repository.patch
diff --git a/pkgs/by-name/ke/keyguard/0002-disable-compose-aot.patch b/pkgs/by-name/ke/keyguard/0002-disable-compose-aot.patch
diff --git a/pkgs/by-name/ke/keyguard/deps.json b/pkgs/by-name/ke/keyguard/deps.json
diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d9d06c584fc6e864c4bbd7589b0a6795247c8f2f.patch
