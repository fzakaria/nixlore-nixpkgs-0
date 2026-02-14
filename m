From: "GovanifY" <me@govanify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flood: 4.12.2 -> 4.12.6
Date: Sat, 14 Feb 2026 17:43:01 +0000
Message-ID: <490454.patch.ef1f3386e0a0@nixpkgs.nixlore.dev>
In-Reply-To: <490454@nixpkgs.nixlore.dev>
References: <490454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490454/commits/ef1f3386e0a0b7f1e75ef7be5d59bf2837eaa9f7
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flood/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flood/package.nix b/pkgs/by-name/fl/flood/package.nix
index c2f5b2792275..17cacf9b5883 100644
--- a/pkgs/by-name/fl/flood/package.nix
+++ b/pkgs/by-name/fl/flood/package.nix
@@ -10,13 +10,13 @@
 }:
 buildNpmPackage rec {
   pname = "flood";
-  version = "4.12.2";
+  version = "4.12.6";
 
   src = fetchFromGitHub {
     owner = "jesec";
     repo = "flood";
     rev = "v${version}";
-    hash = "sha256-N+6MFxFDfrrp8MLUMjtzdUMDsJGvRPE7SdTedOlrRX4=";
+    hash = "sha256-F1qsUFQG2tWVgKQ4Cet4cRIG37FNLOIfW9bH9dsJeRs=";
   };
 
   nativeBuildInputs = [ pnpm_9 ];
