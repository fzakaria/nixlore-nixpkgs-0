From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eigenmath: 350 -> 351
Date: Fri, 25 Sep 2026 15:47:06 +0000
Message-ID: <566895.patch.00799822d05f@nixpkgs.nixlore.dev>
In-Reply-To: <566895@nixpkgs.nixlore.dev>
References: <566895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566895/commits/00799822d05fe903be209a108dc7b6b994f202b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eigenmath/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ei/eigenmath/package.nix b/pkgs/by-name/ei/eigenmath/package.nix
index 0a599bc0892e..7d277c7adae8 100644
--- a/pkgs/by-name/ei/eigenmath/package.nix
+++ b/pkgs/by-name/ei/eigenmath/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eigenmath";
-  version = "350";
+  version = "351";
 
   src = fetchFromGitHub {
     owner = "georgeweigt";
     repo = "eigenmath";
     tag = finalAttrs.version;
-    hash = "sha256-Depc6mzPK6FEGTUo2BmXoWlyzjQDU8Hiodp5UjxKlQE=";
+    hash = "sha256-V8HNzbNg/YfE9KPPBEeXw5oOkG97AgQcBKDzAAjFvnA=";
   };
 
   checkPhase =
