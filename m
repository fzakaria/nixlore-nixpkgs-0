From: "DarkGuibrine" <me@darkgui.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] keyguard: 2.3.4 -> 3.10.0
Date: Sat, 28 Nov 2026 21:27:03 +0000
Message-ID: <594729.patch.645aeb909d1d@nixpkgs.nixlore.dev>
In-Reply-To: <594729@nixpkgs.nixlore.dev>
References: <594729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594729/commits/645aeb909d1dacf5469e729253e1cc60c911eec9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/AChep/keyguard-app/releases/tag/r20261127
Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
(cherry picked from commit d9d06c584fc6e864c4bbd7589b0a6795247c8f2f)
---
 .../0001-scope-compose-maven-repository.patch |    17 +
 .../keyguard/0002-disable-compose-aot.patch   |    14 +
 pkgs/by-name/ke/keyguard/deps.json            | 10133 +++++++++++-----
 pkgs/by-name/ke/keyguard/package.nix          |   155 +-
 4 files changed, 7566 insertions(+), 2753 deletions(-)
 create mode 100644 pkgs/by-name/ke/keyguard/0001-scope-compose-maven-repository.patch
 create mode 100644 pkgs/by-name/ke/keyguard/0002-disable-compose-aot.patch

[nixlore: this patch is 588379 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ke/keyguard/0001-scope-compose-maven-repository.patch b/pkgs/by-name/ke/keyguard/0001-scope-compose-maven-repository.patch
diff --git a/pkgs/by-name/ke/keyguard/0002-disable-compose-aot.patch b/pkgs/by-name/ke/keyguard/0002-disable-compose-aot.patch
diff --git a/pkgs/by-name/ke/keyguard/deps.json b/pkgs/by-name/ke/keyguard/deps.json
diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/645aeb909d1dacf5469e729253e1cc60c911eec9.patch
