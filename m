From: "areif-dev" <aj@ajreifsnyder.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] river-bsp-layout: 2.1.1 -> 2.2.0
Date: Tue, 24 Nov 2026 03:08:34 +0000
Message-ID: <592397.patch.96c4cebd427b@nixpkgs.nixlore.dev>
In-Reply-To: <592397@nixpkgs.nixlore.dev>
References: <592397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592397/commits/96c4cebd427bd9979a6d693b7ff57f16fb4e0a6d
X-GitHub-Login: areif-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-bsp-layout/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/river-bsp-layout/package.nix b/pkgs/by-name/ri/river-bsp-layout/package.nix
index 7705ee94a668..075f65ba8715 100644
--- a/pkgs/by-name/ri/river-bsp-layout/package.nix
+++ b/pkgs/by-name/ri/river-bsp-layout/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "river-bsp-layout";
-  version = "2.1.1";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "areif-dev";
     repo = "river-bsp-layout";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-/R9v3NGsSG4JJtdk0sJX7ahRolRmJMwMP48JRmLffXc=";
+    hash = "sha256-GfNCMYm97XMKm4oBkUZp1L28IqUL17kiDOEL4C9ZF78=";
   };
 
-  cargoHash = "sha256-kfeRGT/qgZRPfXl03JYRF1CVPIIiGPIdxLORiA6QWu4=";
+  cargoHash = "sha256-iooSaG/eWcNnQ5GJrUaSWoulA9zuGZ0CqgWuj/9t44s=";
 
   meta = {
     homepage = "https://github.com/areif-dev/river-bsp-layout";
