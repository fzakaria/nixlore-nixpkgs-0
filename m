From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] satisfactorymodmanager: enable structuredAttrs
Date: Sat, 05 Dec 2026 22:20:04 +0000
Message-ID: <598121.patch.ccaa2ef0d304@nixpkgs.nixlore.dev>
In-Reply-To: <598121@nixpkgs.nixlore.dev>
References: <598121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598121/commits/ccaa2ef0d30473a6d57b4bdb78bb33fb54d9ecd4
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/satisfactorymodmanager/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sa/satisfactorymodmanager/package.nix b/pkgs/by-name/sa/satisfactorymodmanager/package.nix
index 3f100d700ba7..19eedb7a4ed1 100644
--- a/pkgs/by-name/sa/satisfactorymodmanager/package.nix
+++ b/pkgs/by-name/sa/satisfactorymodmanager/package.nix
@@ -106,6 +106,8 @@ buildGoModule rec {
     })
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     broken = stdenv.hostPlatform.isDarwin;
     description = "Mod manager and modloader for Satisfactory";
