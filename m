From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gocryptfs: 2.6.1 -> 2.7.0
Date: Thu, 12 Nov 2026 03:08:18 +0000
Message-ID: <586999.patch.5575447a6339@nixpkgs.nixlore.dev>
In-Reply-To: <586999@nixpkgs.nixlore.dev>
References: <586999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586999/commits/5575447a6339a770c283ce2bddd928899c11d05e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gocryptfs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gocryptfs/package.nix b/pkgs/by-name/go/gocryptfs/package.nix
index 7411469c34bb..26d38ef9045c 100644
--- a/pkgs/by-name/go/gocryptfs/package.nix
+++ b/pkgs/by-name/go/gocryptfs/package.nix
@@ -12,18 +12,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "gocryptfs";
-  version = "2.6.1";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "rfjakob";
     repo = "gocryptfs";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-uQLFcabN418m1dvogJ71lJeTF3F9JycK/8qCPaXblSU=";
+    sha256 = "sha256-c7vBcaNlISzbkK5MFFFzmQMstvinYH4jX/hBBUbGZWk=";
   };
 
   patches = [ ./0001-mount.go-try-fusermount3-suid-wrapper-and-fallback-t.patch ];
 
-  vendorHash = "sha256-dvOROh5TsMl+52RvKmDG4ftNv3WF19trgttu5BGWktU=";
+  vendorHash = "sha256-6K8J4VttEbvehq8mc8sc0jgh8/buS295JWyJJA9QIBQ=";
 
   nativeBuildInputs = [
     makeWrapper
