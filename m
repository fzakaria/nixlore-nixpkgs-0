From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scarlett2: 0-unstable-2024-04-06 -> 1.0-unstable-2026-06-15
Date: Sun, 16 Aug 2026 10:37:08 +0000
Message-ID: <553278.patch.b63c22fcd15e@nixpkgs.nixlore.dev>
In-Reply-To: <553278@nixpkgs.nixlore.dev>
References: <553278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553278/commits/b63c22fcd15ef1a1f67750b922d65d7734453ef5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scarlett2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scarlett2/package.nix b/pkgs/by-name/sc/scarlett2/package.nix
index 30eb6364b48c..3b7cacbe0763 100644
--- a/pkgs/by-name/sc/scarlett2/package.nix
+++ b/pkgs/by-name/sc/scarlett2/package.nix
@@ -22,13 +22,13 @@ stdenv.mkDerivation {
 
   pname = "scarlett2";
 
-  version = "0-unstable-2024-04-06";
+  version = "1.0-unstable-2026-06-15";
 
   src = fetchFromGitHub {
     owner = "geoffreybennett";
     repo = "scarlett2";
-    rev = "1c262bcac11bceb6da8334b8f5b56d3c9331bfc8";
-    hash = "sha256-yhmXVfys300NwZ8UJ7WvOyNkGP3OkIVoRaToF+SenQA=";
+    rev = "c8eba1425e7162fb76ce3df42090b6b10482cae1";
+    hash = "sha256-Un838hdM7t2A/ttmtl4gN6P0S8zLv4fNALTNHMFjzW4=";
   };
 
   buildInputs = [
