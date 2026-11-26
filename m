From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubeone: 1.15.0 -> 1.15.1
Date: Thu, 26 Nov 2026 19:15:33 +0000
Message-ID: <593775.patch.5506e6ec78f1@nixpkgs.nixlore.dev>
In-Reply-To: <593775@nixpkgs.nixlore.dev>
References: <593775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593775/commits/5506e6ec78f10aee22fed7f02d21bbc8388df52e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubeone/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubeone/package.nix b/pkgs/by-name/ku/kubeone/package.nix
index 4296c6bbb11e..57ee4ed992b4 100644
--- a/pkgs/by-name/ku/kubeone/package.nix
+++ b/pkgs/by-name/ku/kubeone/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubeone";
-  version = "1.15.0";
+  version = "1.15.1";
 
   src = fetchFromGitHub {
     owner = "kubermatic";
     repo = "kubeone";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ZIKqKW1HIObBa/W088PxUHojLAD+wpx7vab3stTUP6w=";
+    hash = "sha256-d4op8tBMfFdVIZ7Jcqbi+F+GgwKp4BsGO9xGzO0NDL8=";
   };
 
-  vendorHash = "sha256-PsEN74TPtFeMc4iC3N7Z6cT0mzrp32RC2HUdT960GgQ=";
+  vendorHash = "sha256-CL3/BDV1tGqQ0pW69Vlr0G1I+jpScZH4JJlCv3YrDiw=";
 
   ldflags = [
     "-s"
