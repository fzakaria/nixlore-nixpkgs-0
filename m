From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qlever: 0.5.47 -> 0.5.48
Date: Thu, 25 Jun 2026 09:21:17 +0000
Message-ID: <535205.patch.47cc1443c3f4@nixpkgs.nixlore.dev>
In-Reply-To: <535205@nixpkgs.nixlore.dev>
References: <535205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535205/commits/47cc1443c3f48206f7fbae8a4c5c334caf692ffb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ql/qlever/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ql/qlever/package.nix b/pkgs/by-name/ql/qlever/package.nix
index 30b4eee93aab..1edf06eb784b 100644
--- a/pkgs/by-name/ql/qlever/package.nix
+++ b/pkgs/by-name/ql/qlever/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qlever";
-  version = "0.5.47";
+  version = "0.5.48";
 
   src = fetchFromGitHub {
     owner = "ad-freiburg";
     repo = "qlever";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sRV3OZTg9Q2Nvys0OgMbBGRqWPm+8P9zJD9rcaEEZ/Y=";
+    hash = "sha256-CqrwsUXjM5VwsNkLDkXgT6ZfqFZIuz2oPKVqO4z2t3A=";
     fetchSubmodules = true;
   };
 
