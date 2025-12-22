From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaidan: 0.13.0-unstable-2025-12-13 -> 0.13.0-unstable-2025-12-25
Date: Mon, 22 Dec 2025 15:12:19 +0000
Message-ID: <473315.patch.02f05872e25c@nixpkgs.nixlore.dev>
In-Reply-To: <473315@nixpkgs.nixlore.dev>
References: <473315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473315/commits/02f05872e25c12ae2af84b638ee8e30616b2d664
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kaidan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kaidan/package.nix b/pkgs/by-name/ka/kaidan/package.nix
index 531c1b50bff1..cca4bfed4d03 100644
--- a/pkgs/by-name/ka/kaidan/package.nix
+++ b/pkgs/by-name/ka/kaidan/package.nix
@@ -21,14 +21,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kaidan";
-  version = "0.13.0-unstable-2025-12-13";
+  version = "0.13.0-unstable-2025-12-25";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "network";
     repo = "kaidan";
-    rev = "eb43bd732997f52c630dc94d45682713c2bb5c75";
-    hash = "sha256-YIK6te7pjD28M/5bkPnYojGeaBNk8j8pt1VPlh+OnXE=";
+    rev = "834d89c2115a48188e827089db05a88db5dc1f8f";
+    hash = "sha256-o7x6Ib9zL4akzjvz+mSACQHyj2xH6RzoCniumNjK1lw=";
   };
 
   patches = [
