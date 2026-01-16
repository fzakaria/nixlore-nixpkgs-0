From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] untrunc-anthwlock: 0-unstable-2026-01-09 -> 0-unstable-2026-02-04
Date: Fri, 16 Jan 2026 03:20:03 +0000
Message-ID: <480576.patch.b5fa2d1ba11c@nixpkgs.nixlore.dev>
In-Reply-To: <480576@nixpkgs.nixlore.dev>
References: <480576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480576/commits/b5fa2d1ba11c6a342e5ee428bb417764d7939767
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/untrunc-anthwlock/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/untrunc-anthwlock/package.nix b/pkgs/by-name/un/untrunc-anthwlock/package.nix
index bcdc5e6c7bed..963fab954413 100644
--- a/pkgs/by-name/un/untrunc-anthwlock/package.nix
+++ b/pkgs/by-name/un/untrunc-anthwlock/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "untrunc-anthwlock";
-  version = "0-unstable-2026-01-09";
+  version = "0-unstable-2026-02-04";
 
   src = fetchFromGitHub {
     owner = "anthwlock";
     repo = "untrunc";
-    rev = "8dc8ee2eb3ba5655906d6f462e8f5fc89fcbff97";
-    hash = "sha256-WgzqHFryNbKbMusKVLYhOMCuAYDH1P9/l1K5PJi7E6U=";
+    rev = "d286625fb51bf67b7f8536ce7d0340455d3b208b";
+    hash = "sha256-qW9ql5oqu1r9weRptUQuBokg5Una6HwuI4P6kVe3NZ0=";
   };
 
   nativeBuildInputs = [
