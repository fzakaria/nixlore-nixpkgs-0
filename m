From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvi: 7.9.33 -> 8.0.34
Date: Sat, 31 Oct 2026 04:25:34 +0000
Message-ID: <581264.patch.bc25ff0d8779@nixpkgs.nixlore.dev>
In-Reply-To: <581264@nixpkgs.nixlore.dev>
References: <581264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581264/commits/bc25ff0d87792fd29a87b8f33c9267b13ca21cb6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openvi/package.nix b/pkgs/by-name/op/openvi/package.nix
index ba435c565bac..95b2601d33cc 100644
--- a/pkgs/by-name/op/openvi/package.nix
+++ b/pkgs/by-name/op/openvi/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvi";
-  version = "7.9.33";
+  version = "8.0.34";
 
   src = fetchFromGitHub {
     owner = "johnsonjh";
     repo = "OpenVi";
     tag = finalAttrs.version;
-    hash = "sha256-TGljDbQZw8s+9W+otmpI6MdupRuKSDi4GBFHz+nmLdg=";
+    hash = "sha256-exWAh8V47bjIMANgyME9Tre8Rg5J9ezveHtwS1xZykQ=";
   };
 
   nativeBuildInputs = [ pkg-config ];
