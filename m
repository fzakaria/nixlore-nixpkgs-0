From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dxx-rebirth: 0.60.0-beta2-unstable-2026-11-15 -> 0.60.0-beta2-unstable-2026-11-24
Date: Mon, 23 Nov 2026 15:18:44 +0000
Message-ID: <592157.patch.a0747241b52d@nixpkgs.nixlore.dev>
In-Reply-To: <592157@nixpkgs.nixlore.dev>
References: <592157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592157/commits/a0747241b52dbe5f5aa021dccb3758be03e2bd70
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dx/dxx-rebirth/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dx/dxx-rebirth/package.nix b/pkgs/by-name/dx/dxx-rebirth/package.nix
index 209f12f0cf24..075d8dfcadea 100644
--- a/pkgs/by-name/dx/dxx-rebirth/package.nix
+++ b/pkgs/by-name/dx/dxx-rebirth/package.nix
@@ -24,13 +24,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "dxx-rebirth";
-  version = "0.60.0-beta2-unstable-2026-11-15";
+  version = "0.60.0-beta2-unstable-2026-11-24";
 
   src = fetchFromGitHub {
     owner = "dxx-rebirth";
     repo = "dxx-rebirth";
-    rev = "fda30d3aa27e36ce6d72465d8dcf78dd44b64c26";
-    hash = "sha256-v3IKVSTZmABmCxn1iUj0mwMEOj6djf15LDSuZ3Rcwqk=";
+    rev = "3155f19a3ef9af53128fddc84d61b81332bea77b";
+    hash = "sha256-BmJDWHwhbbemCfAIvAgxuNKUVqGC7wJ9aN0eSbIpu44=";
   };
 
   nativeBuildInputs = [
