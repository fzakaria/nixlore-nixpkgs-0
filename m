From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roswell: 26.02.116 -> 26.10.117
Date: Sun, 11 Oct 2026 18:41:53 +0000
Message-ID: <572914.patch.a044a703efa3@nixpkgs.nixlore.dev>
In-Reply-To: <572914@nixpkgs.nixlore.dev>
References: <572914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572914/commits/a044a703efa363f33be8d5dcfcd1435b2f5464f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roswell/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/roswell/package.nix b/pkgs/by-name/ro/roswell/package.nix
index 3b6ab6e7a958..69aae4ad7820 100644
--- a/pkgs/by-name/ro/roswell/package.nix
+++ b/pkgs/by-name/ro/roswell/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "roswell";
-  version = "26.02.116";
+  version = "26.10.117";
 
   src = fetchFromGitHub {
     owner = "roswell";
     repo = "roswell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-saKCLr1Nmzl+zcPbYSXt7o82hh6vYhACCfUUzEs/31E=";
+    hash = "sha256-JPiBhwePHuYRZEPI+Od1rSLnOLyqnSsBFB4qFTHx5QM=";
   };
 
   patches = [
