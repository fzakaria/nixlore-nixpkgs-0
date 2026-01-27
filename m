From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chessx: 1.6.2 -> 1.6.10
Date: Tue, 27 Jan 2026 07:17:05 +0000
Message-ID: <484300.patch.7cdf2fdfeaca@nixpkgs.nixlore.dev>
In-Reply-To: <484300@nixpkgs.nixlore.dev>
References: <484300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484300/commits/7cdf2fdfeacaf823aaeacda89bd7f66f830022ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chessx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chessx/package.nix b/pkgs/by-name/ch/chessx/package.nix
index 47d996717eaa..5e0da14f00d4 100644
--- a/pkgs/by-name/ch/chessx/package.nix
+++ b/pkgs/by-name/ch/chessx/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "chessx";
-  version = "1.6.2";
+  version = "1.6.10";
 
   src = fetchurl {
     url = "mirror://sourceforge/chessx/chessx-${finalAttrs.version}.tgz";
-    hash = "sha256-uwkdhJywLWMJl4/ihMnxqFwnTzUSL+kca5wwiabiD4A=";
+    hash = "sha256-d8bvP4nYw+oTel9LsNzYOyYQRvrL3gbq7iI0N60ccy8=";
   };
 
   nativeBuildInputs = [
