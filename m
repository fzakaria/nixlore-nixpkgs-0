From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foks-server: 0.1.7 -> 0.1.8
Date: Tue, 09 Jun 2026 20:49:58 +0000
Message-ID: <530075.patch.eb0085960e3e@nixpkgs.nixlore.dev>
In-Reply-To: <530075@nixpkgs.nixlore.dev>
References: <530075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530075/commits/eb0085960e3eea0603c2be5874220ce28784f2c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foks-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/foks-server/package.nix b/pkgs/by-name/fo/foks-server/package.nix
index 5cffeb4a7033..ffafc702982d 100644
--- a/pkgs/by-name/fo/foks-server/package.nix
+++ b/pkgs/by-name/fo/foks-server/package.nix
@@ -20,16 +20,16 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "foks-server";
-  version = "0.1.7";
+  version = "0.1.8";
 
   src = fetchFromGitHub {
     owner = "foks-proj";
     repo = "go-foks";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UZ4BZ2/S44hnG+uLHtWR/qqQtr6tbbQbQOgIrN4ciT0=";
+    hash = "sha256-JY0ec+LNRQf0S8gTeazvQhvQ7LRM3zz1qvopGPaKM1k=";
   };
 
-  vendorHash = "sha256-+ysHa5KNhoxtoXPgOWC9ZDJKYqF+84s7oyxRib2S6a8=";
+  vendorHash = "sha256-W0lyLy7k3xin8VSdxNgeh1FpHprOKIDduHIW3Oqk1LY=";
 
   postPatch = ''
     cd ./server/web/templates
