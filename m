From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtail: 3.4.21 -> 3.4.23
Date: Wed, 02 Dec 2026 11:01:01 +0000
Message-ID: <596553.patch.e5d754d98414@nixpkgs.nixlore.dev>
In-Reply-To: <596553@nixpkgs.nixlore.dev>
References: <596553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596553/commits/e5d754d984148d4e43bc9ebc0bdd03a2e3ceb20f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mt/mtail/package.nix b/pkgs/by-name/mt/mtail/package.nix
index d170002ffc41..4b1f892fc647 100644
--- a/pkgs/by-name/mt/mtail/package.nix
+++ b/pkgs/by-name/mt/mtail/package.nix
@@ -8,14 +8,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "mtail";
-  version = "3.4.21";
+  version = "3.4.23";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jaqx0r";
     repo = "mtail";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jQGAQSjQVX/Jnl4KT9u2ymKbWlKeEugyDe1byd5xUfA=";
+    hash = "sha256-xhHglNHNIs51Au79D0H1GG/EIuT6dJkbQT4dzcrGLsU=";
   };
 
   proxyVendor = true;
