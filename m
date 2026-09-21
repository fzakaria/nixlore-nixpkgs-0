From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leocad: 25.09 -> 26.09
Date: Mon, 21 Sep 2026 18:47:08 +0000
Message-ID: <565623.patch.9a142e96f237@nixpkgs.nixlore.dev>
In-Reply-To: <565623@nixpkgs.nixlore.dev>
References: <565623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565623/commits/9a142e96f237ee408b0f72309d25b25db16eaa01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leocad/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/leocad/package.nix b/pkgs/by-name/le/leocad/package.nix
index 9f5fd988c3b9..3efe559158a3 100644
--- a/pkgs/by-name/le/leocad/package.nix
+++ b/pkgs/by-name/le/leocad/package.nix
@@ -26,13 +26,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "leocad";
-  version = "25.09";
+  version = "26.09";
 
   src = fetchFromGitHub {
     owner = "leozide";
     repo = "leocad";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Utiy9JBKaPddb2yNv1Ta61KIB1vCsayZlxagn3or5UE=";
+    hash = "sha256-2lsYVdDQrqkOW6o/2BZpmu64mANzmwUlfT1E/UjJxLg=";
   };
 
   nativeBuildInputs = [
