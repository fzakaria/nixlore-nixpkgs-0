From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-vault: 7.18.0 -> 7.19.2
Date: Tue, 01 Dec 2026 08:40:18 +0000
Message-ID: <596016.patch.8d4a444b09ed@nixpkgs.nixlore.dev>
In-Reply-To: <596016@nixpkgs.nixlore.dev>
References: <596016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596016/commits/8d4a444b09ed87b2e84f4705f37c18764015854a
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ByteNess/aws-vault/compare/v7.18.0...v7.19.2
---
 pkgs/by-name/aw/aws-vault/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/aws-vault/package.nix b/pkgs/by-name/aw/aws-vault/package.nix
index 4421612850a1..1547f1fa10f7 100644
--- a/pkgs/by-name/aw/aws-vault/package.nix
+++ b/pkgs/by-name/aw/aws-vault/package.nix
@@ -10,17 +10,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "aws-vault";
-  version = "7.18.0";
+  version = "7.19.2";
 
   src = fetchFromGitHub {
     owner = "ByteNess";
     repo = "aws-vault";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-yV9cl6C/NFbQI3836jN5wW2TnyJVsWilTqcQyzzXgNc=";
+    hash = "sha256-ay9EAQZuk/Oc99INXQ/5zYDSXnzSQWRiVZm/xDha4Vs=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-CgEs9Svr8YnWPc0hju4bjs4yYXsAgw6Jy8ul7y/lzWQ=";
+  vendorHash = "sha256-gtxaO9UdEneiVRnr1Jrs1paLQpQ2g/xb8OlK6GIi+ZM=";
 
   nativeBuildInputs = [
     installShellFiles
