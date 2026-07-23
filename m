From: "Jaakko Paju" <36770267+JPaju@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metals: 1.6.7 -> 1.6.8
Date: Thu, 23 Jul 2026 20:51:34 +0000
Message-ID: <545024.patch.0ede4d7c4f44@nixpkgs.nixlore.dev>
In-Reply-To: <545024@nixpkgs.nixlore.dev>
References: <545024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545024/commits/0ede4d7c4f44d25bb9e703da04e7791c7aed57da
X-GitHub-Login: jpaju
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metals/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/metals/package.nix b/pkgs/by-name/me/metals/package.nix
index f33fd0036989..109b53fd8e94 100644
--- a/pkgs/by-name/me/metals/package.nix
+++ b/pkgs/by-name/me/metals/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "metals";
-  version = "1.6.7";
+  version = "1.6.8";
 
   deps = stdenv.mkDerivation {
     name = "metals-deps-${finalAttrs.version}";
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
-    outputHash = "sha256-2ly1vO+06EalQjEekRwm/g2wfdbq26IcEQscfM14Gvc=";
+    outputHash = "sha256-LdZ6I7zOUTHgS/TTo0T6Dh+Kb3YpgJg8gK0UngsA7Gs=";
   };
 
   nativeBuildInputs = [
