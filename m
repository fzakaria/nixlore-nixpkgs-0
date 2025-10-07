From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsegfault: 0-unstable-2022-11-13 -> 0-unstable-2025-10-01
Date: Tue, 07 Oct 2025 20:52:37 +0000
Message-ID: <449651.patch.28458575ac8f@nixpkgs.nixlore.dev>
In-Reply-To: <449651@nixpkgs.nixlore.dev>
References: <449651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449651/commits/28458575ac8f54b4192a24964271c9c8496dd3ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsegfault/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libsegfault/package.nix b/pkgs/by-name/li/libsegfault/package.nix
index bcf95e1df5e4..98d426de1da1 100644
--- a/pkgs/by-name/li/libsegfault/package.nix
+++ b/pkgs/by-name/li/libsegfault/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "libsegfault";
-  version = "0-unstable-2022-11-13";
+  version = "0-unstable-2025-10-01";
 
   src = fetchFromGitHub {
     owner = "jonathanpoelen";
     repo = "libsegfault";
-    rev = "8bca5964613695bf829c96f7a3a14dbd8304fe1f";
-    sha256 = "vKtY6ZEkyK2K+BzJCSo30f9MpERpPlUnarFIlvJ1Giw=";
+    rev = "30346f0103d6c301d5be28ec59c57396a9939931";
+    sha256 = "AlR5lVo/lQ8RPY2/mlztwhOmWqINU0hHVE6as5D2s8k=";
   };
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.hostPlatform.isDarwin) "-DBOOST_STACKTRACE_GNU_SOURCE_NOT_REQUIRED=1";
