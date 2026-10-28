From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtklock: 4.0.0 -> 5.0.0
Date: Wed, 28 Oct 2026 01:38:27 +0000
Message-ID: <579887.patch.eaea96e1f49c@nixpkgs.nixlore.dev>
In-Reply-To: <579887@nixpkgs.nixlore.dev>
References: <579887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579887/commits/eaea96e1f49c40a48a70ae67335bc913a3e44008
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtklock/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gt/gtklock/package.nix b/pkgs/by-name/gt/gtklock/package.nix
index 79f0842878f3..9e6969464c03 100644
--- a/pkgs/by-name/gt/gtklock/package.nix
+++ b/pkgs/by-name/gt/gtklock/package.nix
@@ -16,13 +16,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtklock";
   # Must run nixpkgs-review between version changes
-  version = "4.0.0";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "jovanlanik";
     repo = "gtklock";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-e/JRJtQAyIvQhL5hSbY7I/f12Z9g2N0MAHQvX+aXz8Q=";
+    hash = "sha256-ZNK8eGTuHva8nohR6U5WqZXoh5SfHF2GH0iafxoskrI=";
   };
 
   nativeBuildInputs = [
