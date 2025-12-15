From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blend2d: 0.21.2-unstable-2025-11-03 -> 0.21.2-unstable-2025-11-29
Date: Mon, 15 Dec 2025 10:00:01 +0000
Message-ID: <470979.patch.eef86199a6f4@nixpkgs.nixlore.dev>
In-Reply-To: <470979@nixpkgs.nixlore.dev>
References: <470979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470979/commits/eef86199a6f46f1fcff092ce546ab9ca465de0c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blend2d/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blend2d/package.nix b/pkgs/by-name/bl/blend2d/package.nix
index 85b1dec72dbf..717608aca030 100644
--- a/pkgs/by-name/bl/blend2d/package.nix
+++ b/pkgs/by-name/bl/blend2d/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "blend2d";
-  version = "0.21.2-unstable-2025-11-03";
+  version = "0.21.2-unstable-2025-11-29";
 
   src = fetchFromGitHub {
     owner = "blend2d";
     repo = "blend2d";
-    rev = "def0d1238c3e5d0983bb848e5676049d829e435b";
-    hash = "sha256-b9DlgJNpMSLMM+xrM7sKVRH/DAoGHhOrwq5sw4OKH+k=";
+    rev = "6dbc2cefbc996379e07104e34519a440b49b15d7";
+    hash = "sha256-25moUXRikLCFDWcWy4SP2uAE02kyxlAf8PxZTMtnW9U=";
   };
 
   outputs = [
