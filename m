From: "w191923" <eymeric.dechelette@worldline.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-meta: 26.05 -> 26.05.1
Date: Mon, 01 Jun 2026 15:23:11 +0000
Message-ID: <526746.patch.e5049aed7696@nixpkgs.nixlore.dev>
In-Reply-To: <526746@nixpkgs.nixlore.dev>
References: <526746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526746/commits/e5049aed76965a7075526f6e2a6dd94f5e59daa0
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-meta/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-meta/package.nix b/pkgs/by-name/ma/mautrix-meta/package.nix
index 437f5622a114..2d264f144cd0 100644
--- a/pkgs/by-name/ma/mautrix-meta/package.nix
+++ b/pkgs/by-name/ma/mautrix-meta/package.nix
@@ -15,8 +15,8 @@
 
 buildGoModule rec {
   pname = "mautrix-meta";
-  version = "26.05";
-  tag = "v0.2605.0";
+  version = "26.05.1";
+  tag = "v0.2605.1";
 
   subPackages = [ "cmd/mautrix-meta" ];
 
@@ -24,7 +24,7 @@ buildGoModule rec {
     owner = "mautrix";
     repo = "meta";
     inherit tag;
-    hash = "sha256-zpolDtwGulDTiojJPnkj9O0D5b4rgPYQX6A28rvuvM0=";
+    hash = "sha256-Lc4DfZ1lznbTIKWi3SMbdOAefCoa9unUvvQlsP6ZdRo=";
   };
 
   buildInputs = lib.optional (!withGoolm) olm;
