From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmpc: 0.11.0 -> 0.12.0
Date: Fri, 11 Dec 2026 10:58:45 +0000
Message-ID: <600729.patch.78adada9725a@nixpkgs.nixlore.dev>
In-Reply-To: <600729@nixpkgs.nixlore.dev>
References: <600729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600729/commits/78adada9725a08707522b2930f0d422649d6736d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmpc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rm/rmpc/package.nix b/pkgs/by-name/rm/rmpc/package.nix
index b46dde55f64b..d524ca1c1b4f 100644
--- a/pkgs/by-name/rm/rmpc/package.nix
+++ b/pkgs/by-name/rm/rmpc/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rmpc";
-  version = "0.11.0";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "mierak";
     repo = "rmpc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-IcWn15tKlThuLR8s/4KtaHm4np8B8UaKYQsyEWlQoB4=";
+    hash = "sha256-eH4aKqqavhcycRxNob6m/nroDH2b0YOTnewpVzdoFMw=";
   };
 
-  cargoHash = "sha256-DDOJqA5S+JiRCOgAPqw1k1b8SNCLS0aKsJsFqlykZDI=";
+  cargoHash = "sha256-uHI0N6MCIhzio3RkjtloNUSa9ycRPCIjMq04q7MN+jk=";
 
   nativeBuildInputs = [
     installShellFiles
