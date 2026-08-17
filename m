From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] minimal-bootstrap.patchelf-static: 0.19.1 -> 0.15.2
Date: Mon, 17 Aug 2026 18:54:53 +0000
Message-ID: <553684.patch.9f323b7ef1df@nixpkgs.nixlore.dev>
In-Reply-To: <553684@nixpkgs.nixlore.dev>
References: <553684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553684/commits/9f323b7ef1df90fd095c3a0f92f1c5dd9c25fbe6
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/patchelf/static.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/patchelf/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/patchelf/static.nix
index b84c0ae20b28..05a46ac67653 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/patchelf/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/patchelf/static.nix
@@ -17,11 +17,11 @@
 }:
 let
   pname = "patchelf-static";
-  version = "0.19.1";
+  version = "0.15.2";
 
   src = fetchurl {
     url = "https://github.com/NixOS/patchelf/releases/download/${version}/patchelf-${version}.tar.gz";
-    sha256 = "sha256-SREIco8SDOBbU5k0tBp1AjUDGm34q8a0flev994VCU0=";
+    sha256 = "sha256-DWn63A3rY/5GZlu9qZ6gIJy4G7PWDPVRCE+dvsB8u2w=";
   };
 in
 bash.runCommand "${pname}-${version}"
