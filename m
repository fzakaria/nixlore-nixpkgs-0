From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qjackctl: 1.0.4 -> 1.0.5
Date: Tue, 17 Feb 2026 00:50:09 +0000
Message-ID: <491225.patch.257707a95211@nixpkgs.nixlore.dev>
In-Reply-To: <491225@nixpkgs.nixlore.dev>
References: <491225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491225/commits/257707a95211eeed7f0bfbc04bb4dec67f70c87f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qj/qjackctl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qj/qjackctl/package.nix b/pkgs/by-name/qj/qjackctl/package.nix
index 9b65e393808d..3ab1abdc4678 100644
--- a/pkgs/by-name/qj/qjackctl/package.nix
+++ b/pkgs/by-name/qj/qjackctl/package.nix
@@ -13,14 +13,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.0.4";
+  version = "1.0.5";
   pname = "qjackctl";
 
   src = fetchFromGitHub {
     owner = "rncbc";
     repo = "qjackctl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eZ3PBacRdMJCHHwE0qYi4jgSb7G7uS2Q+j02EdnSYqA=";
+    hash = "sha256-A4zoKqEO84kOfPwrkngv3EEXegCOs4QqFaS9KmgcKf4=";
   };
 
   buildInputs = [
