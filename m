From: "CobraSoftware" <169102765+CobraSoftware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add @cobra
Date: Mon, 22 Jun 2026 01:02:07 +0000
Message-ID: <534094.patch.734b7129aee5@nixpkgs.nixlore.dev>
In-Reply-To: <534094@nixpkgs.nixlore.dev>
References: <534094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534094/commits/734b7129aee540efd71addd71974ce124f03dbab
X-GitHub-Login: CobraSoftware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         | 7 +++++++
 pkgs/by-name/ar/arduino-cli/package.nix | 1 +
 2 files changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ed1f2c3b5540..80c2eb478235 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5481,6 +5481,13 @@
     githubId = 180339;
     name = "Andrew Cobb";
   };
+  cobrasoftware = {
+    name = "Cobra";
+    email = "nix.sector025@passinbox.com";
+    github = "CobraSoftware";
+    githubId = 169102765;
+
+  };
   coca = {
     github = "Coca162";
     githubId = 62479942;
diff --git a/pkgs/by-name/ar/arduino-cli/package.nix b/pkgs/by-name/ar/arduino-cli/package.nix
index 59ae9d870d4d..e9af3ecd786f 100644
--- a/pkgs/by-name/ar/arduino-cli/package.nix
+++ b/pkgs/by-name/ar/arduino-cli/package.nix
@@ -92,6 +92,7 @@ let
       maintainers = with lib.maintainers; [
         ryantm
         sfrijters
+        cobrasoftware
       ];
     };
 
