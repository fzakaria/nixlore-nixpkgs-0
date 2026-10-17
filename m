From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] librist: enable separateDebugInfo
Date: Sat, 17 Oct 2026 14:16:02 +0000
Message-ID: <575279.patch.294fb0d7a82e@nixpkgs.nixlore.dev>
In-Reply-To: <575279@nixpkgs.nixlore.dev>
References: <575279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575279/commits/294fb0d7a82e44dee4cc729f236a3543cb6992dc
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librist/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/librist/package.nix b/pkgs/by-name/li/librist/package.nix
index f8702ac193b1..c658be04d1b1 100644
--- a/pkgs/by-name/li/librist/package.nix
+++ b/pkgs/by-name/li/librist/package.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
   strictDeps = true;
+  separateDebugInfo = true;
 
   src = fetchFromGitLab {
     domain = "code.videolan.org";
