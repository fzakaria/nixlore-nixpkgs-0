From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-ofi-nccl: 1.21.1 -> 1.22.0a2
Date: Sat, 10 Oct 2026 16:28:32 +0000
Message-ID: <572541.patch.116ce79b1471@nixpkgs.nixlore.dev>
In-Reply-To: <572541@nixpkgs.nixlore.dev>
References: <572541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572541/commits/116ce79b147142f97a5753d28c2bfef52f5e6dd1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-ofi-nccl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-ofi-nccl/package.nix b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
index 8dcbe39f09ba..7339c7cffffb 100644
--- a/pkgs/by-name/aw/aws-ofi-nccl/package.nix
+++ b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-ofi-nccl";
-  version = "1.21.1";
+  version = "1.22.0a2";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "aws";
     repo = "aws-ofi-nccl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-foer3lY1VeiJrIHTiwXhYEjWARTGjs9bpjFgK2k9L7I=";
+    hash = "sha256-UebQHwzRrVy6MQH8DC2qzTIvzoYVBrEO2Q1AYDbIDkA=";
   };
 
   nativeBuildInputs = [
