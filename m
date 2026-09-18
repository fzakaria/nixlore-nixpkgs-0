From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slimevr: 21.0.0 -> 21.1.0
Date: Fri, 18 Sep 2026 05:13:33 +0000
Message-ID: <564440.patch.1ba64cc32641@nixpkgs.nixlore.dev>
In-Reply-To: <564440@nixpkgs.nixlore.dev>
References: <564440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564440/commits/1ba64cc3264101104bd1cb9f5ceedbbb2e8f9cb1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slimevr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slimevr/package.nix b/pkgs/by-name/sl/slimevr/package.nix
index 031769b7c244..62bc41a1e859 100644
--- a/pkgs/by-name/sl/slimevr/package.nix
+++ b/pkgs/by-name/sl/slimevr/package.nix
@@ -16,13 +16,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "slimevr";
-  version = "21.0.0";
+  version = "21.1.0";
 
   src = fetchFromGitHub {
     owner = "SlimeVR";
     repo = "SlimeVR-Server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LOlK4K61/dDK4oiTuk4PDWMWjuWeTZVBhOLImRuL3dg=";
+    hash = "sha256-V4Re7nMub/sMBK+cCO1Cq/zFdklPNQguQ+6V/okUjuY=";
     # solarxr
     fetchSubmodules = true;
   };
