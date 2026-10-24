From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tock: 2.0.4 -> 2.0.8
Date: Sat, 24 Oct 2026 11:00:40 +0000
Message-ID: <578280.patch.16a2373563fb@nixpkgs.nixlore.dev>
In-Reply-To: <578280@nixpkgs.nixlore.dev>
References: <578280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578280/commits/16a2373563fb83bf9732a40b5ddcf31302d7dbb7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tock/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tock/package.nix b/pkgs/by-name/to/tock/package.nix
index 21d56c674803..24bc48570828 100644
--- a/pkgs/by-name/to/tock/package.nix
+++ b/pkgs/by-name/to/tock/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "tock";
-  version = "2.0.4";
+  version = "2.0.8";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "kriuchkov";
     repo = "tock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8mG25DocVz2cSz2LF2uHPwApCv4KKAYiCm2WGId/zeM=";
+    hash = "sha256-4RvQ0MMJAttWcVPUc07uvYolbkcudB4fNdsCR4k8iEU=";
   };
 
-  vendorHash = "sha256-j8npmhZX2hcZYrtDtJWxUXzrBtf5hPOHkInRfuWVb40=";
+  vendorHash = "sha256-b6zrhDf4iRnnMWIlxCyQjr0LakZbavc11xCu6X0bJOs=";
 
   ldflags = [
     "-s"
