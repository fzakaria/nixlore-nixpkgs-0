From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerdlog: 1.12.0 -> 1.13.0
Date: Thu, 08 Oct 2026 02:43:19 +0000
Message-ID: <571593.patch.d8a652d0e891@nixpkgs.nixlore.dev>
In-Reply-To: <571593@nixpkgs.nixlore.dev>
References: <571593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571593/commits/d8a652d0e8914ddadb1065468fe355b3ee2ae662
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nerdlog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nerdlog/package.nix b/pkgs/by-name/ne/nerdlog/package.nix
index 63ad16e50fa8..c01bb69bf8c2 100644
--- a/pkgs/by-name/ne/nerdlog/package.nix
+++ b/pkgs/by-name/ne/nerdlog/package.nix
@@ -8,7 +8,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "nerdlog";
-  version = "1.12.0";
+  version = "1.13.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
     owner = "dimonomid";
     repo = "nerdlog";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q478aeetAu+lWJYCn3IE4anpghNXRazlFIKPXf+hEhA=";
+    hash = "sha256-0SRmVopu08V2vY6IqfRXiLfmki4IcjsbM0dStKTDqds=";
   };
 
-  vendorHash = "sha256-joQY9gJiyw0fit6bp0gHZ31VxQ4+qHlqeOr/fXfnDPg=";
+  vendorHash = "sha256-HZp35LVba3md/yJlaImpvkpbUOfe8bN9U5gdzOeLS3c=";
 
   buildInputs = [ libx11 ];
 
