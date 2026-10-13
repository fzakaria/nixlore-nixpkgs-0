From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boring: 0.16.1 -> 0.17.0
Date: Tue, 13 Oct 2026 23:14:53 +0000
Message-ID: <573821.patch.cb5f6ef5cb64@nixpkgs.nixlore.dev>
In-Reply-To: <573821@nixpkgs.nixlore.dev>
References: <573821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573821/commits/cb5f6ef5cb64c21a85152b865b24f956dcc531f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boring/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/boring/package.nix b/pkgs/by-name/bo/boring/package.nix
index c405fe9eb56a..754e8353c62e 100644
--- a/pkgs/by-name/bo/boring/package.nix
+++ b/pkgs/by-name/bo/boring/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "boring";
-  version = "0.16.1";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "alebeck";
     repo = "boring";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Llc/zxra07DD3pxsUZGAKN2ltegCeTMTI/jSg76gn3U=";
+    hash = "sha256-lz5t3zLrswNqeASZKkMftVWKLTVHk/VJ7T+6rNY3oVQ=";
   };
 
   nativeBuildInputs = [
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/boring" ];
 
-  vendorHash = "sha256-yjqJ7G9n3c1ABLWynswzLP7B6bSwH1dIYKfVZqJX30g=";
+  vendorHash = "sha256-lEh2cE8IRZ5/oPRhfwvDySjm3Jlof/chaO3C39ouAnk=";
 
   ldflags = [
     "-s"
