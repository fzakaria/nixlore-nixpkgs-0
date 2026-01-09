From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] untrunc-anthwlock: 0-unstable-2024-08-14 -> 0-unstable-2026-01-09
Date: Fri, 09 Jan 2026 12:02:04 +0000
Message-ID: <478386.patch.a2b295a49212@nixpkgs.nixlore.dev>
In-Reply-To: <478386@nixpkgs.nixlore.dev>
References: <478386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478386/commits/a2b295a49212ab1afe17893afcd5debd4d4eecaf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/untrunc-anthwlock/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/untrunc-anthwlock/package.nix b/pkgs/by-name/un/untrunc-anthwlock/package.nix
index f18f9df61fe6..bcdc5e6c7bed 100644
--- a/pkgs/by-name/un/untrunc-anthwlock/package.nix
+++ b/pkgs/by-name/un/untrunc-anthwlock/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "untrunc-anthwlock";
-  version = "0-unstable-2024-08-14";
+  version = "0-unstable-2026-01-09";
 
   src = fetchFromGitHub {
     owner = "anthwlock";
     repo = "untrunc";
-    rev = "13cafedf59369db478af537fb909f0d7fd0eb85f";
-    hash = "sha256-4GIPj8so7POEwxKZzFBoJTu76XKbGHYmXC/ILeo0dVE=";
+    rev = "8dc8ee2eb3ba5655906d6f462e8f5fc89fcbff97";
+    hash = "sha256-WgzqHFryNbKbMusKVLYhOMCuAYDH1P9/l1K5PJi7E6U=";
   };
 
   nativeBuildInputs = [
