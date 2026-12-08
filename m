From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stress-ng: 0.22.02 -> 0.22.03
Date: Tue, 08 Dec 2026 16:07:41 +0000
Message-ID: <599463.patch.c6929db55d50@nixpkgs.nixlore.dev>
In-Reply-To: <599463@nixpkgs.nixlore.dev>
References: <599463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599463/commits/c6929db55d502a1315eff88e1b02476fa1ad72b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stress-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stress-ng/package.nix b/pkgs/by-name/st/stress-ng/package.nix
index 09a4c776e8cf..d9e8b23fee6c 100644
--- a/pkgs/by-name/st/stress-ng/package.nix
+++ b/pkgs/by-name/st/stress-ng/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "stress-ng";
-  version = "0.22.02";
+  version = "0.22.03";
 
   src = fetchFromGitHub {
     owner = "ColinIanKing";
     repo = "stress-ng";
     tag = "V${finalAttrs.version}";
-    hash = "sha256-BnVnZuIU9JjcLnv6RBijhvGc7fMAD03fsZZKwORIgMA=";
+    hash = "sha256-PHGJMSphQ7s6jQMnRn2yjYrrnevUVCOficq+w3jWCvA=";
   };
 
   postPatch = ''
