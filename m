From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add cktiel
Date: Wed, 12 Aug 2026 07:01:11 +0000
Message-ID: <551768.patch.a2603677df73@nixpkgs.nixlore.dev>
In-Reply-To: <551768@nixpkgs.nixlore.dev>
References: <551768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551768/commits/a2603677df73e1df10caa20d39fb81c200105f03
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       | 6 ++++++
 pkgs/by-name/th/throttled/package.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f2ed390c0edb..a50fc3d4ebdc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5289,6 +5289,12 @@
     githubId = 199180;
     name = "Claes Wallin";
   };
+  cktiel = {
+    email = "tiel@tuta.io";
+    github = "cktiel";
+    githubId = 310042450;
+    name = "Artur Cierocki";
+  };
   claes = {
     email = "claes.holmerson@gmail.com";
     github = "claes";
diff --git a/pkgs/by-name/th/throttled/package.nix b/pkgs/by-name/th/throttled/package.nix
index 2c97cc873266..c6cc59d5929a 100644
--- a/pkgs/by-name/th/throttled/package.nix
+++ b/pkgs/by-name/th/throttled/package.nix
@@ -60,6 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/erpalma/throttled";
     license = lib.licenses.mit;
     platforms = [ "x86_64-linux" ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ cktiel ];
   };
 })
