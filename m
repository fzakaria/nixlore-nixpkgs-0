From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] storj-uplink: 1.153.2 -> 1.167.1
Date: Mon, 21 Sep 2026 15:39:26 +0000
Message-ID: <565589.patch.2b542c6512fd@nixpkgs.nixlore.dev>
In-Reply-To: <565589@nixpkgs.nixlore.dev>
References: <565589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565589/commits/2b542c6512fd858930b3595cf7a1d54ae139873f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/storj-uplink/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/storj-uplink/package.nix b/pkgs/by-name/st/storj-uplink/package.nix
index 42e72bffcb0f..d2e149435939 100644
--- a/pkgs/by-name/st/storj-uplink/package.nix
+++ b/pkgs/by-name/st/storj-uplink/package.nix
@@ -6,18 +6,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "storj-uplink";
-  version = "1.153.2";
+  version = "1.167.1";
 
   src = fetchFromGitHub {
     owner = "storj";
     repo = "storj";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wk8oYlwhTPGETie0t6adzkyq5lcshWjyaKXzLsMVrho=";
+    hash = "sha256-UwqHZK5E1t+Xte4sJRotbUCF2JSW+0Jzxgsol/J3/Uk=";
   };
 
   subPackages = [ "cmd/uplink" ];
 
-  vendorHash = "sha256-yKqUus5dcE2k588E8xKMIwcdQnmocuDmFh3wcue0IwA=";
+  vendorHash = "sha256-rt/3wq+auzCIbW4Jgs9fSeRPeQ3tNSUwSjYAmxskvQA=";
 
   ldflags = [
     "-s"
