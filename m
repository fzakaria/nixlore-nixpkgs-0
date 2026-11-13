From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcfflasher: 4.12.2 -> 4.12.6
Date: Fri, 13 Nov 2026 20:53:11 +0000
Message-ID: <587839.patch.4b29984345b2@nixpkgs.nixlore.dev>
In-Reply-To: <587839@nixpkgs.nixlore.dev>
References: <587839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587839/commits/4b29984345b2de3fe22b543832b60985950ffb0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcfflasher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gc/gcfflasher/package.nix b/pkgs/by-name/gc/gcfflasher/package.nix
index bb61fe8dfaf8..d503500b1e58 100644
--- a/pkgs/by-name/gc/gcfflasher/package.nix
+++ b/pkgs/by-name/gc/gcfflasher/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gcfflasher";
-  version = "4.12.2";
+  version = "4.12.6";
 
   src = fetchFromGitHub {
     owner = "dresden-elektronik";
     repo = "gcfflasher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OdVysCsbAUb0J7f+urj/dixzZhuYuotwmkhq57HUR7Q=";
+    hash = "sha256-a3d3jLHLgk6yoz1DchmycHur4kLW8AYMiMy5sstlHQg=";
   };
 
   nativeBuildInputs = [
