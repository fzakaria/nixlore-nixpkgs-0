From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsodium: 1.0.22-unstable-2026-09-28 -> 1.0.22-unstable-2026-10-15
Date: Sat, 17 Oct 2026 21:41:46 +0000
Message-ID: <575410.patch.e588ba054549@nixpkgs.nixlore.dev>
In-Reply-To: <575410@nixpkgs.nixlore.dev>
References: <575410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575410/commits/e588ba05454913786f9ea8cc9eb5fc463a900715
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsodium/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libsodium/package.nix b/pkgs/by-name/li/libsodium/package.nix
index eef03b5648f1..fb4a08fb45eb 100644
--- a/pkgs/by-name/li/libsodium/package.nix
+++ b/pkgs/by-name/li/libsodium/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsodium";
-  version = "1.0.22-unstable-2026-09-28";
+  version = "1.0.22-unstable-2026-10-15";
 
   src = fetchFromGitHub {
     owner = "jedisct1";
     repo = "libsodium";
-    rev = "9dcaa81943641565585482c20f2a211200aa1d89";
-    hash = "sha256-QQlxeUgQDdFweGqsUOso+II64zMfjmmB2sUuF3Vu53o=";
+    rev = "dc7ca095739fe15abf8fdb6122f333da54cb7f7b";
+    hash = "sha256-krfwT/OFcxRGXMvnLSFPJqDUnfqygHGp0TSFHbpV0TA=";
   };
 
   outputs = [
