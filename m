From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zam-plugins: 4.4 -> 4.5
Date: Wed, 13 May 2026 12:50:35 +0000
Message-ID: <519785.patch.ab91b820b71a@nixpkgs.nixlore.dev>
In-Reply-To: <519785@nixpkgs.nixlore.dev>
References: <519785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519785/commits/ab91b820b71a21dd8040705fdce55823abeaee23
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zam-plugins/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zam-plugins/package.nix b/pkgs/by-name/za/zam-plugins/package.nix
index c6fbe41a826e..f62f1f033c93 100644
--- a/pkgs/by-name/za/zam-plugins/package.nix
+++ b/pkgs/by-name/za/zam-plugins/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zam-plugins";
-  version = "4.4";
+  version = "4.5";
 
   src = fetchFromGitHub {
     owner = "zamaudio";
     repo = "zam-plugins";
     tag = finalAttrs.version;
-    hash = "sha256-pjnhDavKnyQjPF4nUO+j1J+Qtw8yIYMY9A5zBMb4zFU=";
+    hash = "sha256-org2/YQooJoP/vQKaT0r7Kkpw+bGCfk2vKjl8HIYsag=";
     fetchSubmodules = true;
   };
 
