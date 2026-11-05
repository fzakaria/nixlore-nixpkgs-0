From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lms: 3.81.0 -> 3.82.0
Date: Thu, 05 Nov 2026 23:16:12 +0000
Message-ID: <583816.patch.d1a1bc59b6bd@nixpkgs.nixlore.dev>
In-Reply-To: <583816@nixpkgs.nixlore.dev>
References: <583816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583816/commits/d1a1bc59b6bddd1015bc13de40d52805c1be05d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lms/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lm/lms/package.nix b/pkgs/by-name/lm/lms/package.nix
index ae02ebb1f80a..6a01fd540de8 100644
--- a/pkgs/by-name/lm/lms/package.nix
+++ b/pkgs/by-name/lm/lms/package.nix
@@ -25,13 +25,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lms";
-  version = "3.81.0";
+  version = "3.82.0";
 
   src = fetchFromGitHub {
     owner = "epoupon";
     repo = "lms";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wyMTnTlKMS4N3zTY4C574BTB88nRugsi21QWjDeLZrg=";
+    hash = "sha256-9wJ8XUCiS6OZNmppyDNIwp8xYYJOQvA/C8UK/GAnAB8=";
   };
 
   strictDeps = true;
