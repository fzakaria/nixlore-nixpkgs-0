From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] invidious: add metadata.changelog and metadata.downloadPage
Date: Wed, 05 Aug 2026 10:10:58 +0000
Message-ID: <549479.patch.155d9ff33f25@nixpkgs.nixlore.dev>
In-Reply-To: <549479@nixpkgs.nixlore.dev>
References: <549479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549479/commits/155d9ff33f25fccf1bb4528af18be4b6bbc150f8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b585887dabbc66e36cdaccc836fe1983ffc320de)
---
 pkgs/by-name/in/invidious/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/in/invidious/package.nix b/pkgs/by-name/in/invidious/package.nix
index 589f0e55d209..db16aec1b94a 100644
--- a/pkgs/by-name/in/invidious/package.nix
+++ b/pkgs/by-name/in/invidious/package.nix
@@ -137,6 +137,8 @@ crystal.buildCrystalPackage rec {
     description = "Open source alternative front-end to YouTube";
     mainProgram = "invidious";
     homepage = "https://invidious.io/";
+    downloadPage = "https://github.com/iv-org/invidious";
+    changelog = "https://github.com/iv-org/invidious/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
       _999eagle
