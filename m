From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free5gc-bsf: 1.0.4 -> 1.0.5
Date: Sat, 03 Oct 2026 10:16:20 +0000
Message-ID: <569741.patch.c0dad610c015@nixpkgs.nixlore.dev>
In-Reply-To: <569741@nixpkgs.nixlore.dev>
References: <569741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569741/commits/c0dad610c01511e11b412a4cf411015f86f337a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free5gc-bsf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/free5gc-bsf/package.nix b/pkgs/by-name/fr/free5gc-bsf/package.nix
index c91f14d492bd..507f01675fa6 100644
--- a/pkgs/by-name/fr/free5gc-bsf/package.nix
+++ b/pkgs/by-name/fr/free5gc-bsf/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "free5gc-bsf";
-  version = "1.0.4";
+  version = "1.0.5";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "free5gc";
     repo = "bsf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W96T31iIGEuQqaTNqEtMxviPd054bpDNMXyfF+JlCb0=";
+    hash = "sha256-hC/XUm1LMtMHomR0o8zPgbb8DPipPNO5lpkjNHJb+58=";
   };
 
-  vendorHash = "sha256-Xj3cwrAwtTM62SvLZ0Dq7KCBYdPRXuRPOo7+917+Rzk=";
+  vendorHash = "sha256-bRih/eZTDOnPPr4AxO+GMOIA1Ogr2RjKzvIokzzfKwQ=";
 
   ldflags = [
     "-X github.com/free5gc/util/version.VERSION=v${finalAttrs.version}"
