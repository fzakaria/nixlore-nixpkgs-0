From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] okteto: 3.25.0 -> 3.26.0
Date: Thu, 10 Dec 2026 17:55:16 +0000
Message-ID: <600445.patch.b430be4100d6@nixpkgs.nixlore.dev>
In-Reply-To: <600445@nixpkgs.nixlore.dev>
References: <600445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600445/commits/b430be4100d64e4b07ae71f777dfe6fb616ca877
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ok/okteto/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ok/okteto/package.nix b/pkgs/by-name/ok/okteto/package.nix
index 1f1778bdc0ea..695c82ec13a2 100644
--- a/pkgs/by-name/ok/okteto/package.nix
+++ b/pkgs/by-name/ok/okteto/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "okteto";
-  version = "3.25.0";
+  version = "3.26.0";
 
   src = fetchFromGitHub {
     owner = "okteto";
     repo = "okteto";
     tag = finalAttrs.version;
-    hash = "sha256-zXjaYUevyzwkQI1Xd4j6dZJigg+D+KuMExrmxS15a5w=";
+    hash = "sha256-UghXNUZO6UPKM/fiLwFVZYWGTuiHDw5dx6dGoedma9k=";
   };
 
-  vendorHash = "sha256-CroivLnXbHU1oqytgpKsuOHG0mbGn0DUSXslUpmndiA=";
+  vendorHash = "sha256-wyio/31qaJew0AYgGMaeI2kPc68oDruRl0TX1HqrSFU=";
 
   __darwinAllowLocalNetworking = true;
 
