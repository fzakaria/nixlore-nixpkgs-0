From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/33] dyalog: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:04:59 +0000
Message-ID: <568021.patch.c7b933c03beb@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/c7b933c03beb34e096b179707e6f4198b267ecc4
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dyalog/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dy/dyalog/package.nix b/pkgs/by-name/dy/dyalog/package.nix
index a926c8fba703..8ac5bc7f42b3 100644
--- a/pkgs/by-name/dy/dyalog/package.nix
+++ b/pkgs/by-name/dy/dyalog/package.nix
@@ -191,7 +191,8 @@ stdenv.mkDerivation (finalAttrs: {
     }.htm";
     description = "Dyalog APL interpreter";
     homepage = "https://www.dyalog.com";
-    license = {
+    license = lib.licenses.mkLicense {
+      shortName = "dyalog";
       fullName = "Dyalog License";
       url = licenseUrl;
       free = false;
