From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switchfin: 0.9.5 -> 0.9.6
Date: Sun, 22 Nov 2026 23:22:20 +0000
Message-ID: <591901.patch.2760e31ee29a@nixpkgs.nixlore.dev>
In-Reply-To: <591901@nixpkgs.nixlore.dev>
References: <591901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591901/commits/2760e31ee29a236bb07189eff891df96aa54eadb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/switchfin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/switchfin/package.nix b/pkgs/by-name/sw/switchfin/package.nix
index fa55401bdf78..b3e7bea2bc11 100644
--- a/pkgs/by-name/sw/switchfin/package.nix
+++ b/pkgs/by-name/sw/switchfin/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "switchfin";
-  version = "0.9.5";
+  version = "0.9.6";
 
   src = fetchFromGitHub {
     owner = "dragonflylee";
     repo = "switchfin";
     rev = finalAttrs.version;
-    hash = "sha256-oYSYIdgkWNWRz9WTIqXOGMen59Do9OZ5aTlU4HCwa90=";
+    hash = "sha256-TLorF0EMM7UvW9TCnym46s+jRIa0fveJb0XmF6iIuCQ=";
     fetchSubmodules = true;
   };
 
