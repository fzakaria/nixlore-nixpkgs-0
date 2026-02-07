From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubetrim: 0.0.1 -> 0.0.2
Date: Sat, 07 Feb 2026 10:51:02 +0000
Message-ID: <487911.patch.86a4f8550a02@nixpkgs.nixlore.dev>
In-Reply-To: <487911@nixpkgs.nixlore.dev>
References: <487911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487911/commits/86a4f8550a0206258a4e7a1a2f449cedb52d082a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubetrim/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kubetrim/package.nix b/pkgs/by-name/ku/kubetrim/package.nix
index 0d0ed2590128..97f2120698bf 100644
--- a/pkgs/by-name/ku/kubetrim/package.nix
+++ b/pkgs/by-name/ku/kubetrim/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubetrim";
-  version = "0.0.1";
+  version = "0.0.2";
 
   src = fetchFromGitHub {
     owner = "alexellis";
     repo = "kubetrim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fX8CbId2ArJlnGkevCSB7eE6Ovs8vJR9+l//k4DgvK4=";
+    hash = "sha256-XYsj4wbVNPfPht9Odqk2FjlhS2uJUQS7vLRUd5rAht4=";
   };
 
   vendorHash = "sha256-m9OuVFlD4F170Q6653HdvUhdULjR2cAttLsUN03XIXo=";
