From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/28] rPackages.tinyimg: fixed build
Date: Mon, 25 May 2026 00:23:02 +0000
Message-ID: <523821.patch.56dec1ba0d5b@nixpkgs.nixlore.dev>
In-Reply-To: <523821@nixpkgs.nixlore.dev>
References: <523821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523821/commits/56dec1ba0d5b94757de04701418faa4018f00a8b
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index c80a145b00e0..4b294800e08f 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -870,6 +870,10 @@ let
       cargo
       rustc
     ];
+    tinyimg = with pkgs; [
+      cargo
+      rustc
+    ];
     caugi = with pkgs; [
       cargo
       rustc
