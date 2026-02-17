From: "Evan Hatch" <evan@evanhatch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] beyla: fix formatting
Date: Tue, 17 Feb 2026 23:27:47 +0000
Message-ID: <491544.patch.d0ef34b25e5e@nixpkgs.nixlore.dev>
In-Reply-To: <491544@nixpkgs.nixlore.dev>
References: <491544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491544/commits/d0ef34b25e5e9714647bd8246c63f3ca4bf6addc
X-GitHub-Login: evanlhatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beyla/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/beyla/package.nix b/pkgs/by-name/be/beyla/package.nix
index ec54ddac8286..53187aa81b59 100644
--- a/pkgs/by-name/be/beyla/package.nix
+++ b/pkgs/by-name/be/beyla/package.nix
@@ -7,6 +7,7 @@
   zlib,
   pkg-config,
 }:
+
 buildGoModule (finalAttrs: {
   pname = "beyla";
   version = "2.8.5";
@@ -21,9 +22,9 @@ buildGoModule (finalAttrs: {
 
   vendorHash = null;
 
-  subPackages = ["cmd/beyla"];
+  subPackages = [ "cmd/beyla" ];
 
-  nativeBuildInputs = [pkg-config];
+  nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
     libbpf
@@ -52,7 +53,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/grafana/beyla";
     changelog = "https://github.com/grafana/beyla/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [evanlhatch];
+    maintainers = with lib.maintainers; [ evanlhatch ];
     mainProgram = "beyla";
     platforms = lib.platforms.linux;
   };
