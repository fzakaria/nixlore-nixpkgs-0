From: "Jaakko Paju" <36770267+JPaju@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metals: 1.6.0 -> 1.6.1
Date: Sun, 03 Aug 2025 19:52:53 +0000
Message-ID: <430732.patch.8d9cc12abd77@nixpkgs.nixlore.dev>
In-Reply-To: <430732@nixpkgs.nixlore.dev>
References: <430732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430732/commits/8d9cc12abd77fb47f32c8880d4339349b71a59c1
X-GitHub-Login: jpaju
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metals/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/metals/package.nix b/pkgs/by-name/me/metals/package.nix
index a913e17d150b..de24f24167c5 100644
--- a/pkgs/by-name/me/metals/package.nix
+++ b/pkgs/by-name/me/metals/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "metals";
-  version = "1.6.0";
+  version = "1.6.1";
 
   deps = stdenv.mkDerivation {
     name = "metals-deps-${finalAttrs.version}";
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
-    outputHash = "sha256-+6u/nnaoCBEQCwhvPs1WQzMnppz7KEWWd1TlzbKYpAU=";
+    outputHash = "sha256-OsA+AWNYBmQ9wfUq1O4WKTf4ANCvBErKLUXH6NRfMss=";
   };
 
   nativeBuildInputs = [
