From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nu_scripts: 0-unstable-2026-10-23 -> 0-unstable-2026-11-21
Date: Sun, 29 Nov 2026 06:24:47 +0000
Message-ID: <594910.patch.18054242bd43@nixpkgs.nixlore.dev>
In-Reply-To: <594910@nixpkgs.nixlore.dev>
References: <594910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594910/commits/18054242bd430aa482467a0db7ff643c448599c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nu_scripts/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nu_scripts/package.nix b/pkgs/by-name/nu/nu_scripts/package.nix
index 36241383b619..b96c0e1f2417 100644
--- a/pkgs/by-name/nu/nu_scripts/package.nix
+++ b/pkgs/by-name/nu/nu_scripts/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "nu_scripts";
-  version = "0-unstable-2026-10-23";
+  version = "0-unstable-2026-11-21";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = "nu_scripts";
-    rev = "ce434708a3d55a2ee0112330a191dec83a35d617";
-    hash = "sha256-uFddCJp620/9cKDvm6okTke5KSs6VwgduGuk1THNksA=";
+    rev = "9bd0c65b9eee45ee748bfba00b2ac50c2fb62c10";
+    hash = "sha256-fmqsDDtvHYPl72LA/pYJ9tWEUjQtHxA/U8m/OQnVhYQ=";
   };
 
   nativeBuildInputs = [ installAgentSkills ];
