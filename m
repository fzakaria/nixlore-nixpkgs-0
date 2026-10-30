From: "Masum Reza" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyperledger-fabric: add johnrtitor as maintainer
Date: Fri, 30 Oct 2026 18:58:09 +0000
Message-ID: <581081.patch.2a7d620ccdda@nixpkgs.nixlore.dev>
In-Reply-To: <581081@nixpkgs.nixlore.dev>
References: <581081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581081/commits/2a7d620ccdda5385297e4fd629368fcf4e62b109
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyperledger-fabric/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hyperledger-fabric/package.nix b/pkgs/by-name/hy/hyperledger-fabric/package.nix
index aa2c0f84a253..00e729cbf6ce 100644
--- a/pkgs/by-name/hy/hyperledger-fabric/package.nix
+++ b/pkgs/by-name/hy/hyperledger-fabric/package.nix
@@ -53,6 +53,6 @@ buildGoModule (finalAttrs: {
     '';
     homepage = "https://wiki.hyperledger.org/display/fabric";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.johnrtitor ];
   };
 })
