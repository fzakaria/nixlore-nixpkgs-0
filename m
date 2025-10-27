From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helmfile-wrapped: 1.1.7 -> 1.1.8
Date: Mon, 27 Oct 2025 01:25:02 +0000
Message-ID: <456054.patch.efc458d578ed@nixpkgs.nixlore.dev>
In-Reply-To: <456054@nixpkgs.nixlore.dev>
References: <456054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456054/commits/efc458d578ed1d4fa86964229521a1877dce8887
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helmfile/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/helmfile/package.nix b/pkgs/by-name/he/helmfile/package.nix
index 0892be8d042c..0f5fa65a90fa 100644
--- a/pkgs/by-name/he/helmfile/package.nix
+++ b/pkgs/by-name/he/helmfile/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule rec {
   pname = "helmfile";
-  version = "1.1.7";
+  version = "1.1.8";
 
   src = fetchFromGitHub {
     owner = "helmfile";
     repo = "helmfile";
     rev = "v${version}";
-    hash = "sha256-DOLlibBuwzP31ZMakcuaeG/fdMDOXqgd8PKts4/gFVo=";
+    hash = "sha256-AbP8P/Y++FT1+If5nt3fJ7ozAO4TggTmatNasoRFaL4=";
   };
 
-  vendorHash = "sha256-l7KQ67Rx2lsaUkpTHBJM6PRqqTdbwkkaeOhsUxj1MMI=";
+  vendorHash = "sha256-rUUWoJoLfujEU1TLtSJmilMY4B7gwG6Bs52AqjO8qgQ=";
 
   proxyVendor = true; # darwin/linux hash mismatch
 
