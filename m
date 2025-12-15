From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaidan: 0.13.0-unstable-2025-12-09 -> 0.13.0-unstable-2025-12-13
Date: Mon, 15 Dec 2025 10:28:24 +0000
Message-ID: <470992.patch.1ed669da4dce@nixpkgs.nixlore.dev>
In-Reply-To: <470992@nixpkgs.nixlore.dev>
References: <470992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470992/commits/1ed669da4dce71c16d6b00ed4d053a7917e5f2bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kaidan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kaidan/package.nix b/pkgs/by-name/ka/kaidan/package.nix
index fb85455a5ebc..531c1b50bff1 100644
--- a/pkgs/by-name/ka/kaidan/package.nix
+++ b/pkgs/by-name/ka/kaidan/package.nix
@@ -21,14 +21,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kaidan";
-  version = "0.13.0-unstable-2025-12-09";
+  version = "0.13.0-unstable-2025-12-13";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "network";
     repo = "kaidan";
-    rev = "d160f34ce1fecb39f4c71530cf2d4ba57bfbd6f4";
-    hash = "sha256-/Nt6XjauaVKdLSZglk3qfd0wxW/VpwzMnVwuF/jGP0s=";
+    rev = "eb43bd732997f52c630dc94d45682713c2bb5c75";
+    hash = "sha256-YIK6te7pjD28M/5bkPnYojGeaBNk8j8pt1VPlh+OnXE=";
   };
 
   patches = [
