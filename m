From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-crx3: 1.6.0 -> 1.7.0
Date: Wed, 01 Apr 2026 11:36:50 +0000
Message-ID: <505670.patch.3560f7ecc979@nixpkgs.nixlore.dev>
In-Reply-To: <505670@nixpkgs.nixlore.dev>
References: <505670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505670/commits/3560f7ecc97979b9cbd1172cf50c71dc50ed9466
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-crx3/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-crx3/package.nix b/pkgs/by-name/go/go-crx3/package.nix
index 0b7401e7a3a9..0a950696f73f 100644
--- a/pkgs/by-name/go/go-crx3/package.nix
+++ b/pkgs/by-name/go/go-crx3/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-crx3";
-  version = "1.6.0";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "mmadfox";
     repo = "go-crx3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XNUOnm898GtCIojWR4tCHZNDHhh+DfJvvBvTDBI8Wzg=";
+    hash = "sha256-2AuVcQIurylmxAT/QUhYvymACWDeUBUn0ukSSn5IzWA=";
   };
 
-  vendorHash = "sha256-LEIB/VZA3rqTeH9SesZ/jrfVddl6xtmoRWHP+RwGmCk=";
+  vendorHash = "sha256-00NpGn0moeDhP8oP7hueRyVnB1enS8iN2fTDfTckIqY=";
 
   ldflags = [
     "-s"
