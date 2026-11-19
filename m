From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monit: 6.0.0 -> 6.1.0
Date: Thu, 19 Nov 2026 12:58:44 +0000
Message-ID: <590451.patch.d61a018c1339@nixpkgs.nixlore.dev>
In-Reply-To: <590451@nixpkgs.nixlore.dev>
References: <590451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590451/commits/d61a018c1339c01c29dbfbd4c261ee43dc25fcd8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/monit/package.nix b/pkgs/by-name/mo/monit/package.nix
index 172a972bce20..66a096387231 100644
--- a/pkgs/by-name/mo/monit/package.nix
+++ b/pkgs/by-name/mo/monit/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "monit";
-  version = "6.0.0";
+  version = "6.1.0";
 
   src = fetchurl {
     url = "https://mmonit.com/monit/dist/monit-${finalAttrs.version}.tar.gz";
-    hash = "sha256-3azSqBIK6yNR5Ehu4EoXeCtQBK7pnyBB2Cm8Tc8qWzs=";
+    hash = "sha256-woQG3JIuZFYAlew+yZ/rjt3T+W57bu0iMJpYZdHqsiY=";
   };
 
   nativeBuildInputs = [
