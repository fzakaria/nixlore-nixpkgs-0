From: "Janik Haag" <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtwirediff: unstable-2023-03-07 -> 0-unstable-2026-06-10
Date: Tue, 09 Jun 2026 22:03:20 +0000
Message-ID: <530110.patch.fd1b6258acb3@nixpkgs.nixlore.dev>
In-Reply-To: <530110@nixpkgs.nixlore.dev>
References: <530110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530110/commits/fd1b6258acb3683ef8701d2a6c7f0c187adbafd5
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtwirediff/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/qt/qtwirediff/package.nix b/pkgs/by-name/qt/qtwirediff/package.nix
index c042a560e7d8..abc58fc69b0c 100644
--- a/pkgs/by-name/qt/qtwirediff/package.nix
+++ b/pkgs/by-name/qt/qtwirediff/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "qtwirediff";
-  version = "unstable-2023-03-07";
+  version = "0-unstable-2026-06-10";
 
   src = fetchFromGitHub {
     owner = "aaptel";
     repo = "qtwirediff";
-    rev = "e0a38180cdf9d94b7535c441487dcefb3a8ec72e";
-    hash = "sha256-QS4PslSHe2qhxayF7IHvtFASgd4A7vVtSY8tFQ6dqXM=";
+    rev = "61d7a7013a74ab4ad5fb2c1041d1f2559bd70644";
+    hash = "sha256-mE8AiY1KVVLDJyz4yRoVqW2Gae021Ww7u9Qb4EGXetA=";
   };
 
   nativeBuildInputs = [
@@ -52,7 +52,5 @@ stdenv.mkDerivation {
     homepage = "https://github.com/aaptel/qtwirediff";
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
-    # error: assignment of member 'trivial' in read-only object
-    broken = true;
   };
 }
