From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faust2lv2: 2.88.0 -> 2.95.5
Date: Sun, 29 Nov 2026 02:06:53 +0000
Message-ID: <594843.patch.c0d4382f098d@nixpkgs.nixlore.dev>
In-Reply-To: <594843@nixpkgs.nixlore.dev>
References: <594843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594843/commits/c0d4382f098de3f6d5a30eeb633730069b9a3202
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
 
