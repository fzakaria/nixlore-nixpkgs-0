From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lessc: 4.7.0 -> 4.8.1
Date: Wed, 29 Jul 2026 01:13:56 +0000
Message-ID: <546902.patch.d4467aa625c2@nixpkgs.nixlore.dev>
In-Reply-To: <546902@nixpkgs.nixlore.dev>
References: <546902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546902/commits/d4467aa625c20cd4543c2d08753ab4a66cd043fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lessc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/lessc/package.nix b/pkgs/by-name/le/lessc/package.nix
index 9fd16beb68a8..ddb0b1585608 100644
--- a/pkgs/by-name/le/lessc/package.nix
+++ b/pkgs/by-name/le/lessc/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lessc";
-  version = "4.7.0";
+  version = "4.8.1";
 
   src = fetchFromGitHub {
     owner = "less";
     repo = "less.js";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j0RfzD7wfpscbHQJQyypvOF729D5a7uGoEFY7KToS14=";
+    hash = "sha256-dAp0I4Zwf7kziH6iYg2lrjPAehurDn/emKkC5vSWDLg=";
   };
 
   pnpmDeps = fetchPnpmDeps {
