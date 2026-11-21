From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dxx-rebirth: 0.60.0-beta2-unstable-2026-08-23 -> 0.60.0-beta2-unstable-2026-11-15
Date: Sat, 21 Nov 2026 18:28:59 +0000
Message-ID: <591402.patch.6370e8db07d4@nixpkgs.nixlore.dev>
In-Reply-To: <591402@nixpkgs.nixlore.dev>
References: <591402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591402/commits/6370e8db07d4df8eb635bb9e7337294e5296a286
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/dx/dxx-rebirth/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dx/dxx-rebirth/package.nix b/pkgs/by-name/dx/dxx-rebirth/package.nix
index 6ffe035b8414..30c35c5c394b 100644
--- a/pkgs/by-name/dx/dxx-rebirth/package.nix
+++ b/pkgs/by-name/dx/dxx-rebirth/package.nix
@@ -24,13 +24,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "dxx-rebirth";
-  version = "0.60.0-beta2-unstable-2026-08-23";
+  version = "0.60.0-beta2-unstable-2026-11-15";
 
   src = fetchFromGitHub {
     owner = "dxx-rebirth";
     repo = "dxx-rebirth";
-    rev = "cb0473dbd5fb6e261223080ba1e60b6d7a228954";
-    hash = "sha256-tW700G15LiIZqxomlYdMO4PZfbjYmInyuSqrl2RXN1w=";
+    rev = "fda30d3aa27e36ce6d72465d8dcf78dd44b64c26";
+    hash = "sha256-v3IKVSTZmABmCxn1iUj0mwMEOj6djf15LDSuZ3Rcwqk=";
   };
 
   nativeBuildInputs = [
