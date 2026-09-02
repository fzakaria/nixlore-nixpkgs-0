From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] popcorntime: Mark insecure
Date: Wed, 02 Sep 2026 20:26:39 +0000
Message-ID: <559276.patch.3060d87ff320@nixpkgs.nixlore.dev>
In-Reply-To: <559276@nixpkgs.nixlore.dev>
References: <559276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559276/commits/3060d87ff3209bc5e84874e135eea6a1aa714ec9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6961a8499068095ea56933326f95299a28306ba4)
---
 pkgs/by-name/po/popcorntime/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/po/popcorntime/package.nix b/pkgs/by-name/po/popcorntime/package.nix
index 3c108c50e007..b32d14d030ad 100644
--- a/pkgs/by-name/po/popcorntime/package.nix
+++ b/pkgs/by-name/po/popcorntime/package.nix
@@ -102,5 +102,8 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ onny ];
     mainProgram = "popcorntime";
+    knownVulnerabilities = [
+      "Uses vendored Electron 6, EOL on May 18, 2020 with many CVEs"
+    ];
   };
 }
