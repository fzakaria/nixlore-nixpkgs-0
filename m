From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-editor: 29.6.1 -> 29.6.2
Date: Sat, 17 Jan 2026 06:42:35 +0000
Message-ID: <480929.patch.c9290a01d4fb@nixpkgs.nixlore.dev>
In-Reply-To: <480929@nixpkgs.nixlore.dev>
References: <480929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480929/commits/c9290a01d4fb29adb7ff2f847c24477f5614cc2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/auto-editor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/auto-editor/package.nix b/pkgs/by-name/au/auto-editor/package.nix
index 3824c3a00534..bd2f4064dd6c 100644
--- a/pkgs/by-name/au/auto-editor/package.nix
+++ b/pkgs/by-name/au/auto-editor/package.nix
@@ -29,13 +29,13 @@
 
 buildNimPackage rec {
   pname = "auto-editor";
-  version = "29.6.1";
+  version = "29.6.2";
 
   src = fetchFromGitHub {
     owner = "WyattBlue";
     repo = "auto-editor";
     tag = version;
-    hash = "sha256-7/ey7nZdy1SnGdW5LjX7dtxyqqvrTuIvtJXMXYVYB6k=";
+    hash = "sha256-fPaJGx0dgHvrE6xvEIRL6EYMPuFgkVUg2quOGuSIgFc=";
   };
 
   lockFile = ./lock.json;
