From: "Steve Purcell" <steve@sanityinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lstk: 1.4.0 -> 1.4.1
Date: Thu, 15 Oct 2026 13:59:19 +0000
Message-ID: <574469.patch.54630604e68a@nixpkgs.nixlore.dev>
In-Reply-To: <574469@nixpkgs.nixlore.dev>
References: <574469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574469/commits/54630604e68a97bc8297492dbaad2443ec2fdfd8
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lstk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ls/lstk/package.nix b/pkgs/by-name/ls/lstk/package.nix
index 332bd85a9762..d52ef067de85 100644
--- a/pkgs/by-name/ls/lstk/package.nix
+++ b/pkgs/by-name/ls/lstk/package.nix
@@ -7,7 +7,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "lstk";
-  version = "1.4.0";
+  version = "1.4.1";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ buildGoModule (finalAttrs: {
     owner = "localstack";
     repo = "lstk";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-kSGK45O0ktPuJgDvQTIo4H7R9zw63y2JTyQqtzcdpvs=";
+    sha256 = "sha256-VmfqtkTQQpONPz7ls3vUuu0pEUsRVqBHlBmPudxAuIY=";
   };
 
-  vendorHash = "sha256-Jdgip/Ltr/stDFlcaCZ7hoBrVZCc/NkN6EgXUSW7Pwk=";
+  vendorHash = "sha256-5pN2n3gwO7NrREs8fccyAFZS3ZPF+mFR11IB9My3+zs=";
 
   excludedPackages = "test/integration";
 
