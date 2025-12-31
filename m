From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icestudio: 0.12-unstable-2025-12-06 -> 0.12-unstable-2025-12-27
Date: Wed, 31 Dec 2025 03:43:29 +0000
Message-ID: <475473.patch.72d701131bb0@nixpkgs.nixlore.dev>
In-Reply-To: <475473@nixpkgs.nixlore.dev>
References: <475473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475473/commits/72d701131bb027454ffe933963df0e5caab76b64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icestudio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ic/icestudio/package.nix b/pkgs/by-name/ic/icestudio/package.nix
index 7f0c08d971a9..5394a078f55b 100644
--- a/pkgs/by-name/ic/icestudio/package.nix
+++ b/pkgs/by-name/ic/icestudio/package.nix
@@ -13,13 +13,13 @@
 
 let
   # Use unstable because it has improvements for finding python
-  version = "0.12-unstable-2025-12-06";
+  version = "0.12-unstable-2025-12-27";
 
   src = fetchFromGitHub {
     owner = "FPGAwars";
     repo = "icestudio";
-    rev = "dcabb1fa0003763a00f81c7a566672bcfc095cc6";
-    hash = "sha256-SBsQTQiZICgmVW0YaptNHzClqed4kIE66F737IntGag=";
+    rev = "fbc1e0378be4911289e3ba32db4b303e40acf954";
+    hash = "sha256-ddMo+XdDbikWO3m+VsaYgQC8dtR7j4FjiDtDisptN78=";
   };
 
   collection = fetchurl {
