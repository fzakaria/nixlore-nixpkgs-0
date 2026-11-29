From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faust2jackrust: 2.88.0 -> 2.95.5
Date: Sun, 29 Nov 2026 01:32:56 +0000
Message-ID: <594835.patch.6dedf99fa06d@nixpkgs.nixlore.dev>
In-Reply-To: <594835@nixpkgs.nixlore.dev>
References: <594835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594835/commits/6dedf99fa06d5f04316974dbd7c2903656629077
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faust2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faust2/package.nix b/pkgs/by-name/fa/faust2/package.nix
index f8d90bc272da..8a7d71f499a1 100644
--- a/pkgs/by-name/fa/faust2/package.nix
+++ b/pkgs/by-name/fa/faust2/package.nix
@@ -23,13 +23,13 @@
 
 let
 
-  version = "2.88.0";
+  version = "2.95.5";
 
   src = fetchFromGitHub {
     owner = "grame-cncm";
     repo = "faust";
     tag = version;
-    hash = "sha256-S6P0WqxnCvMp7DsbAnGkBZg/wOedu4b9TggcGA2iQdw=";
+    hash = "sha256-dkKg/Au8C6vLCucwkPQlEYnLY46x4+di5UeGFDVUSoY=";
     fetchSubmodules = true;
   };
 
