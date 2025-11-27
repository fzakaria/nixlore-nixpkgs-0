From: "Vonfry" <dev@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdlib: 1.8.55 -> 1.8.57
Date: Thu, 27 Nov 2025 12:35:06 +0000
Message-ID: <465585.patch.c99195225d7b@nixpkgs.nixlore.dev>
In-Reply-To: <465585@nixpkgs.nixlore.dev>
References: <465585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465585/commits/c99195225d7bfcb018d66bf4cf57e609730dabe6
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tdlib/td/compare/6f4ee8703898f7829c442c74c5170beada171962...6f4ee8703898f7829c442c74c5170beada171962
---
 pkgs/by-name/td/tdlib/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/td/tdlib/package.nix b/pkgs/by-name/td/tdlib/package.nix
index 5e37a9a8ccee..a12b1d55029f 100644
--- a/pkgs/by-name/td/tdlib/package.nix
+++ b/pkgs/by-name/td/tdlib/package.nix
@@ -38,7 +38,7 @@ in
 
 stdenv.mkDerivation {
   pname = if tde2eOnly then "tde2e" else "tdlib";
-  version = "1.8.55";
+  version = "1.8.57";
 
   src = fetchFromGitHub {
     owner = "tdlib";
@@ -47,8 +47,8 @@ stdenv.mkDerivation {
     # The tdlib authors do not set tags for minor versions, but
     # external programs depending on tdlib constrain the minor
     # version, hence we set a specific commit with a known version.
-    rev = "7d257dcda5dd2c616c1146540ef51147c5bb2c69";
-    hash = "sha256-oWA+geEUjl0fDqVuXxNL5gbgtXJTghaDWZlETheXZnA=";
+    rev = "6f4ee8703898f7829c442c74c5170beada171962";
+    hash = "sha256-G0wy//IkI/hVDeMRdZey1sagShu0bEM9/m9z/t1K/Co=";
   };
 
   buildInputs = [
