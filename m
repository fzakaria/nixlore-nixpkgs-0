From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libytnef: 2.1.2 -> 2.1.5
Date: Fri, 20 Nov 2026 16:49:56 +0000
Message-ID: <590913.patch.dab248a4b112@nixpkgs.nixlore.dev>
In-Reply-To: <590913@nixpkgs.nixlore.dev>
References: <590913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590913/commits/dab248a4b11277eeca47f4c17bf004870e0b6907
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libytnef/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libytnef/package.nix b/pkgs/by-name/li/libytnef/package.nix
index 9513c3a5dab3..d5c66aa641ad 100644
--- a/pkgs/by-name/li/libytnef/package.nix
+++ b/pkgs/by-name/li/libytnef/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libytnef";
-  version = "2.1.2";
+  version = "2.1.5";
 
   src = fetchFromGitHub {
     owner = "Yeraze";
     repo = "ytnef";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-kQb45Da0T7wWi1IivA8Whk+ECL2nyFf7Gc0gK1HKj2c=";
+    hash = "sha256-p8H5f+fKqJ4yvuhjQVlIJ3By6C77ZM0pEHXeGfKeTZk=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
