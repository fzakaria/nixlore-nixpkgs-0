From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nct6687d: 0-unstable-2025-10-24 -> 0-unstable-2026-01-16
Date: Sun, 14 Dec 2025 03:13:58 +0000
Message-ID: <470598.patch.5b0b8bea69e1@nixpkgs.nixlore.dev>
In-Reply-To: <470598@nixpkgs.nixlore.dev>
References: <470598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470598/commits/5b0b8bea69e1a1e45614f65bbb66a0f80f6fd836
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nct6687d/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/nct6687d/default.nix b/pkgs/os-specific/linux/nct6687d/default.nix
index 3025e3507599..5602e5dd68f9 100644
--- a/pkgs/os-specific/linux/nct6687d/default.nix
+++ b/pkgs/os-specific/linux/nct6687d/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "nct6687d";
-  version = "0-unstable-2025-10-24";
+  version = "0-unstable-2026-01-16";
 
   src = fetchFromGitHub {
     owner = "Fred78290";
     repo = "nct6687d";
-    rev = "15089b021875bf69381735e504268aaf269a5724";
-    hash = "sha256-HRaB+Fy+u7kdyZFFr7hfKN8rz10hT1DW9bN7K5NW7FM=";
+    rev = "01351faf8baa05db57630bb0a7aa9fa30fd3023a";
+    hash = "sha256-oUQApLJEP9Fvkb6Z6WnLk3VyMluM7OTLoKw/RvAXq0k=";
   };
 
   setSourceRoot = ''
