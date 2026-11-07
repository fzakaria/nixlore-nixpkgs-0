From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubexporter: 0.9.1 -> 0.10.8
Date: Sat, 07 Nov 2026 14:12:32 +0000
Message-ID: <584505.patch.0539f2257efa@nixpkgs.nixlore.dev>
In-Reply-To: <584505@nixpkgs.nixlore.dev>
References: <584505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584505/commits/0539f2257efad51e5438c117d8b0f5d36d9ab9f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubexporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubexporter/package.nix b/pkgs/by-name/ku/kubexporter/package.nix
index 1fd5a35b02ba..eabf96341c6d 100644
--- a/pkgs/by-name/ku/kubexporter/package.nix
+++ b/pkgs/by-name/ku/kubexporter/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubexporter";
-  version = "0.9.1";
+  version = "0.10.8";
 
   src = fetchFromGitHub {
     owner = "bakito";
     repo = "kubexporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lj9AAW51lWxUJWKi/xoyUsFjFEb4hXrTD63loNIjsXY=";
+    hash = "sha256-2qScXitvdPiMBsisI4J3Z78/RJzJBPhq2hxGQe+pE9E=";
   };
 
-  vendorHash = "sha256-M7l2NeH3mcIhcBafxWPbrC3mU2GKLB89B1aQZJi7ysI=";
+  vendorHash = "sha256-1bU1jazCcx9lJf7RUewRzlvz+glPq86eOi4YVSx0au4=";
 
   ldflags = [
     "-s"
