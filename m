From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] genann: 1.0.0 -> 1.1.1
Date: Thu, 06 Aug 2026 07:27:36 +0000
Message-ID: <549795.patch.e8043e11f636@nixpkgs.nixlore.dev>
In-Reply-To: <549795@nixpkgs.nixlore.dev>
References: <549795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549795/commits/e8043e11f63612c58acebca6ec2052d16bf211e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/genann/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/genann/package.nix b/pkgs/by-name/ge/genann/package.nix
index 8cc0dedfa7db..5c2ec0f338e2 100644
--- a/pkgs/by-name/ge/genann/package.nix
+++ b/pkgs/by-name/ge/genann/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "genann";
-  version = "1.0.0";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "codeplea";
     repo = "genann";
     rev = "v${finalAttrs.version}";
-    sha256 = "0z45ndpd4a64i6jayr4yxfcr5h87bsmhm7lfgnbp35pnfywiclmq";
+    sha256 = "sha256-WZuJbCJZXjJE4X6pAcWvlDqHMw3bEdFIBbTvFJNXM04=";
   };
 
   dontBuild = true;
