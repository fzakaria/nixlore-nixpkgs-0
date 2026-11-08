From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-nuke: 3.68.3 -> 3.69.1
Date: Sun, 08 Nov 2026 02:35:16 +0000
Message-ID: <584799.patch.9ce76a64708c@nixpkgs.nixlore.dev>
In-Reply-To: <584799@nixpkgs.nixlore.dev>
References: <584799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584799/commits/9ce76a64708c1399ec1c0e61ea3a5d173ab69cb8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-nuke/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/aws-nuke/package.nix b/pkgs/by-name/aw/aws-nuke/package.nix
index aecaa4e3e7e8..54e73b81e136 100644
--- a/pkgs/by-name/aw/aws-nuke/package.nix
+++ b/pkgs/by-name/aw/aws-nuke/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "aws-nuke";
-  version = "3.68.3";
+  version = "3.69.1";
 
   src = fetchFromGitHub {
     owner = "ekristen";
     repo = "aws-nuke";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-loPyAMBmBdRhs0VSiiIA0fXgFBYOp2j8h4vyiJggHnE=";
+    hash = "sha256-gciKi1isN9/Tu+zSq2QrYf1MOY10qIRXD3I+8Q3/EaQ=";
   };
 
-  vendorHash = "sha256-DpgtvgU6IIWQKc6BWmJ7uAoNumuaqPqRLZG3tetl1qk=";
+  vendorHash = "sha256-y6nsYTj/pfOpwPXLIi0Hjv/Pksrl2IMQrzjjvqvtbPw=";
 
   subPackages = [ "." ];
 
