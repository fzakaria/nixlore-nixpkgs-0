From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nct6687d: 0-unstable-2025-08-23 -> 0-unstable-2025-10-24
Date: Sat, 25 Oct 2025 18:08:04 +0000
Message-ID: <455598.patch.8b80d7f643a9@nixpkgs.nixlore.dev>
In-Reply-To: <455598@nixpkgs.nixlore.dev>
References: <455598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455598/commits/8b80d7f643a99ed955a1b2a77108e25f933169f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nct6687d/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/nct6687d/default.nix b/pkgs/os-specific/linux/nct6687d/default.nix
index dbb1a1537343..451b4f7abc1a 100644
--- a/pkgs/os-specific/linux/nct6687d/default.nix
+++ b/pkgs/os-specific/linux/nct6687d/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "nct6687d";
-  version = "0-unstable-2025-08-23";
+  version = "0-unstable-2025-10-24";
 
   src = fetchFromGitHub {
     owner = "Fred78290";
     repo = "nct6687d";
-    rev = "b4c600d60ad26f01d11f75d40cb574c5e77e11b6";
-    hash = "sha256-w/4mZZbGi+tTEJW25h+E8yi4YYfv7cxaMlVR7TkQCdc=";
+    rev = "15089b021875bf69381735e504268aaf269a5724";
+    hash = "sha256-HRaB+Fy+u7kdyZFFr7hfKN8rz10hT1DW9bN7K5NW7FM=";
   };
 
   setSourceRoot = ''
