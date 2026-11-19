From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etcd_3_7: 3.7.3 -> 3.7.4
Date: Thu, 19 Nov 2026 01:46:57 +0000
Message-ID: <590194.patch.fda4e0404828@nixpkgs.nixlore.dev>
In-Reply-To: <590194@nixpkgs.nixlore.dev>
References: <590194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590194/commits/fda4e0404828777cc0485e71aecb4820803c5af5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etcd_3_7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/et/etcd_3_7/package.nix b/pkgs/by-name/et/etcd_3_7/package.nix
index 325774dec676..d10608b8cb39 100644
--- a/pkgs/by-name/et/etcd_3_7/package.nix
+++ b/pkgs/by-name/et/etcd_3_7/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "etcd";
-  version = "3.7.3";
+  version = "3.7.4";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,12 +21,12 @@ buildGoModule (finalAttrs: {
     owner = "etcd-io";
     repo = "etcd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+MNq3Ucj0qYXLOclSHhxISnoham07Vbs+K8Qyx/CSXk=";
+    hash = "sha256-cml5WxaPa9zh1h26hD0o48rKIWdf/TuUKPCT0SboEGc=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
 
-  vendorHash = "sha256-i5lFN/ZmEh67mgpyfLPNX/IpGJ4SYjql00fvlQ1p9pg=";
+  vendorHash = "sha256-g1/iv+/KjG7LDcJJ5Nwhn9AJdtDzgZhWCl7n22Uk8Ts=";
 
   overrideModAttrs = _: {
     buildPhase = ''
