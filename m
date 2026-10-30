From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hyperledger-fabric: 2.5.13 -> 3.1.5
Date: Fri, 30 Oct 2026 18:58:08 +0000
Message-ID: <581081.patch.00b2784008a3@nixpkgs.nixlore.dev>
In-Reply-To: <581081@nixpkgs.nixlore.dev>
References: <581081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581081/commits/00b2784008a36cefdb372b57febec626aa0d7668
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyperledger-fabric/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyperledger-fabric/package.nix b/pkgs/by-name/hy/hyperledger-fabric/package.nix
index 53eff41a9d80..aa2c0f84a253 100644
--- a/pkgs/by-name/hy/hyperledger-fabric/package.nix
+++ b/pkgs/by-name/hy/hyperledger-fabric/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "hyperledger-fabric";
-  version = "2.5.13";
+  version = "3.1.5";
 
   src = fetchFromGitHub {
     owner = "hyperledger";
     repo = "fabric";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HLDafeDe7eXuVZ8JqGYIr5Y5YicsR3PaDX/UeSqg8Vw=";
+    hash = "sha256-UKkGt+FzEgTitCHeaRRigc33oe9qe9zoQNt9QZQEA88=";
   };
 
   vendorHash = null;
