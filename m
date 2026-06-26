From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uthash: 2.3.0 -> 2.4.0
Date: Fri, 26 Jun 2026 00:31:42 +0000
Message-ID: <535437.patch.0db12fb6e4d5@nixpkgs.nixlore.dev>
In-Reply-To: <535437@nixpkgs.nixlore.dev>
References: <535437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535437/commits/0db12fb6e4d5be16ef13c0c5fed739739af703c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/uthash/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ut/uthash/package.nix b/pkgs/by-name/ut/uthash/package.nix
index 03576564438c..60296d2114d7 100644
--- a/pkgs/by-name/ut/uthash/package.nix
+++ b/pkgs/by-name/ut/uthash/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uthash";
-  version = "2.3.0";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "troydhanson";
     repo = "uthash";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-F0M5ENT3bMn3dD16Oaq9mBFYOWzVliVWupAIrLc2nkQ=";
+    sha256 = "sha256-pEuBQVQSszuL7dIPZYSAyrr3tf6BTc/NWMBoFESCYkw=";
   };
 
   doCheck = true;
