From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eliza: 0-unstable-2026-07-28 -> 0-unstable-2026-08-10
Date: Tue, 11 Aug 2026 17:15:44 +0000
Message-ID: <551557.patch.a595896fbfe7@nixpkgs.nixlore.dev>
In-Reply-To: <551557@nixpkgs.nixlore.dev>
References: <551557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551557/commits/a595896fbfe7e5fac6f589701b9ec8f4dfb96034
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/eliza/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/eliza/package.nix b/pkgs/by-name/el/eliza/package.nix
index 6e579c8a2255..9b1f7eefad2d 100644
--- a/pkgs/by-name/el/eliza/package.nix
+++ b/pkgs/by-name/el/eliza/package.nix
@@ -7,12 +7,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eliza";
-  version = "0-unstable-2026-07-28";
+  version = "0-unstable-2026-08-10";
   src = fetchFromGitHub {
     owner = "anthay";
     repo = "ELIZA";
-    rev = "31e8df29971773375305f87d26d52633683c3edc";
-    hash = "sha256-95xTWpeUsfLaawOtzdXV5XjhxTBkmP6U3WVtc/ebvJQ=";
+    rev = "8d97abbf24b182295f76506b6f8d92f6c1f2d075";
+    hash = "sha256-THl1hpQ0mLkU/EddcbQuH7XjRLDoNfFOmkfY4qhjQZk=";
   };
 
   doCheck = true;
