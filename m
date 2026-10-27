From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vg: 1.77.0 -> 1.78.0
Date: Tue, 27 Oct 2026 07:25:15 +0000
Message-ID: <579569.patch.cb58186e8d0e@nixpkgs.nixlore.dev>
In-Reply-To: <579569@nixpkgs.nixlore.dev>
References: <579569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579569/commits/cb58186e8d0edd557271704335bd9078386a27c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vg/vg/package.nix b/pkgs/by-name/vg/vg/package.nix
index b0c80a267db5..dc3d9a72f21b 100644
--- a/pkgs/by-name/vg/vg/package.nix
+++ b/pkgs/by-name/vg/vg/package.nix
@@ -43,13 +43,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vg";
-  version = "1.77.0";
+  version = "1.78.0";
 
   src = fetchFromGitHub {
     owner = "vgteam";
     repo = "vg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PZ/SYj9Mtebwbav+Pu42eakSERHl2XQ/neQ6ftu2kGI=";
+    hash = "sha256-jhpDUBcpid7ulX1ng9gyEj+IxnRiEZ+5IqS0wStxDU0=";
     fetchSubmodules = true;
   };
 
