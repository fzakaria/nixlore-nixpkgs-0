From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] affine: unpin nodejs version
Date: Sat, 05 Dec 2026 16:31:32 +0000
Message-ID: <598003.patch.e3184cb25c2c@nixpkgs.nixlore.dev>
In-Reply-To: <598003@nixpkgs.nixlore.dev>
References: <598003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598003/commits/e3184cb25c2cb31816870fe028691abec70856d8
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/af/affine/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
index e7b15aa8dc87..52903e46e037 100644
--- a/pkgs/by-name/af/affine/package.nix
+++ b/pkgs/by-name/af/affine/package.nix
@@ -6,7 +6,7 @@
   replaceVars,
   rustPlatform,
   electron,
-  nodejs_22,
+  nodejs,
   yarn-berry_4,
   cacert,
   writableTmpDirAsHomeHook,
@@ -29,7 +29,6 @@ let
   hostPlatform = stdenvNoCC.hostPlatform;
   nodePlatform = hostPlatform.node.platform;
   nodeArch = hostPlatform.node.arch;
-  nodejs = nodejs_22;
   yarn-berry = yarn-berry_4.override { inherit nodejs; };
   productName = if buildType != "stable" then "AFFiNE-${buildType}" else "AFFiNE";
   binName = lib.toLower productName;
