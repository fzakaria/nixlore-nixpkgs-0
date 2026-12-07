From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopass-jsonapi: 1.17.5 -> 1.17.6
Date: Mon, 07 Dec 2026 02:17:15 +0000
Message-ID: <598559.patch.3cafaba824f2@nixpkgs.nixlore.dev>
In-Reply-To: <598559@nixpkgs.nixlore.dev>
References: <598559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598559/commits/3cafaba824f2260baff5686d171fb9494f27b036
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopass-jsonapi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopass-jsonapi/package.nix b/pkgs/by-name/go/gopass-jsonapi/package.nix
index f1473da11c47..48218bd55137 100644
--- a/pkgs/by-name/go/gopass-jsonapi/package.nix
+++ b/pkgs/by-name/go/gopass-jsonapi/package.nix
@@ -25,16 +25,16 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "gopass-jsonapi";
-  version = "1.17.5";
+  version = "1.17.6";
 
   src = fetchFromGitHub {
     owner = "gopasspw";
     repo = "gopass-jsonapi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qJAN/gwjJjhOryfjyi99kuLMti2ydG8MleEm5/7TkPc=";
+    hash = "sha256-qdFYqIgyciPmOhHmLnvAugYW19oDtnuu5egyfkTu9es=";
   };
 
-  vendorHash = "sha256-YNB0NO4VyrJq7+ScizHozT+304Ec/W2THyxWmj9RoNs=";
+  vendorHash = "sha256-UXwr4Qpb05QJhmwUwxvS2v1YuV1MGiC+Q5v+sZg0uL4=";
 
   subPackages = [ "." ];
 
