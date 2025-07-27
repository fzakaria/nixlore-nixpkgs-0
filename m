From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avalanchego: 1.13.2 -> 1.14.1-randomize-compaction
Date: Sun, 27 Jul 2025 22:51:37 +0000
Message-ID: <428945.patch.1828413c909f@nixpkgs.nixlore.dev>
In-Reply-To: <428945@nixpkgs.nixlore.dev>
References: <428945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428945/commits/1828413c909f1f96abaa182d1510ecac62490e06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avalanchego/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/av/avalanchego/package.nix b/pkgs/by-name/av/avalanchego/package.nix
index 4bb85ddcbb7c..f75caf89f94c 100644
--- a/pkgs/by-name/av/avalanchego/package.nix
+++ b/pkgs/by-name/av/avalanchego/package.nix
@@ -7,19 +7,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "avalanchego";
-  version = "1.13.2";
+  version = "1.14.1-randomize-compaction";
 
   src = fetchFromGitHub {
     owner = "ava-labs";
     repo = "avalanchego";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XGRGjoZyhvcQFhfZIYdljT77SUxrWhD46F6ckxD602Q=";
+    hash = "sha256-4LdBKdgf9JcEwl0km1jws5yEH3fmq2oj8GqvepChP6g=";
   };
 
   # https://github.com/golang/go/issues/57529
   proxyVendor = true;
 
-  vendorHash = "sha256-mff3Hlkp6gfq8HS7ypz9QikbDo98SwHF3g3Bq3i9RMY=";
+  vendorHash = "sha256-kqrQjEJnXAcWe+4xgz3UJBncMRCqCUpCv0YICoD5ehw=";
 
   subPackages = [ "main" ];
 
