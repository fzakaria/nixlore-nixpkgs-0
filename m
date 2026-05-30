From: "fluddsskark" <129863335+fluddsskark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix the names
Date: Sat, 30 May 2026 08:12:12 +0000
Message-ID: <525870.patch.6e3925b6ff39@nixpkgs.nixlore.dev>
In-Reply-To: <525870@nixpkgs.nixlore.dev>
References: <525870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525870/commits/6e3925b6ff39281ffc15e558fe073749ba6ed346
X-GitHub-Login: fluddsskark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notblood/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/notblood/package.nix b/pkgs/by-name/no/notblood/package.nix
index 9b5f9cce6a5a..1c56cb4bfbf3 100644
--- a/pkgs/by-name/no/notblood/package.nix
+++ b/pkgs/by-name/no/notblood/package.nix
@@ -8,8 +8,8 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "dethrace";
-  version = "0.9.0";
+  pname = "notblood";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "clipmove";
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = ''
-    install -Dm755 dethrace $out/bin/dethrace
+    install -Dm755 notblood $out/bin/notblood
   '';
 
   meta = {
