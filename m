From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comigo: 1.3.0 -> 1.3.3
Date: Thu, 09 Jul 2026 08:12:50 +0000
Message-ID: <539856.patch.64513caf3b92@nixpkgs.nixlore.dev>
In-Reply-To: <539856@nixpkgs.nixlore.dev>
References: <539856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539856/commits/64513caf3b92fb89bb9c354fb04b1c0823347e96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comigo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/comigo/package.nix b/pkgs/by-name/co/comigo/package.nix
index 906571b91b38..1459248f6432 100644
--- a/pkgs/by-name/co/comigo/package.nix
+++ b/pkgs/by-name/co/comigo/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "comigo";
-  version = "1.3.0";
+  version = "1.3.3";
 
   src = fetchFromGitHub {
     owner = "yumenaka";
     repo = "comigo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6EnKIpcGFMNY3NRy/QBVgsSXGwBgxsjr1TgOD0cEW7k=";
+    hash = "sha256-9pjyhVsJ+MXls0prAbQD+O407PlPS/f4CN79qEyfe08=";
   };
 
-  vendorHash = "sha256-ehK1fqHrSy6J6DThBR7s+LA+nP5DHDkwSRsR/NIg4g8=";
+  vendorHash = "sha256-CEBKcDpGu+oQnezLhhPHgogPHt03yZLPviHtQC+jw9w=";
 
   subPackages = [ "." ];
 
