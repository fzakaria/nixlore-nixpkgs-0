From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubeone: 1.14.4 -> 1.15.0
Date: Sat, 14 Nov 2026 03:20:45 +0000
Message-ID: <587945.patch.a6589de8e0f7@nixpkgs.nixlore.dev>
In-Reply-To: <587945@nixpkgs.nixlore.dev>
References: <587945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587945/commits/a6589de8e0f7a24a85c0aa8f21edb94b33c32c33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubeone/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubeone/package.nix b/pkgs/by-name/ku/kubeone/package.nix
index 7854c8ea6fd9..4296c6bbb11e 100644
--- a/pkgs/by-name/ku/kubeone/package.nix
+++ b/pkgs/by-name/ku/kubeone/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubeone";
-  version = "1.14.4";
+  version = "1.15.0";
 
   src = fetchFromGitHub {
     owner = "kubermatic";
     repo = "kubeone";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-mZCTz8Cuay8hvSh5344gRZalDQWhPGsioc08/sZgaBE=";
+    hash = "sha256-ZIKqKW1HIObBa/W088PxUHojLAD+wpx7vab3stTUP6w=";
   };
 
-  vendorHash = "sha256-bcCZ5u77bpisP6All2D5bvvVIEaQjB3SBqSWy9iFQLY=";
+  vendorHash = "sha256-PsEN74TPtFeMc4iC3N7Z6cT0mzrp32RC2HUdT960GgQ=";
 
   ldflags = [
     "-s"
