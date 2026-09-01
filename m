From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfastjson: 1.2304.0 -> 1.2609.0
Date: Tue, 01 Sep 2026 17:32:05 +0000
Message-ID: <558862.patch.2cb2ee32e536@nixpkgs.nixlore.dev>
In-Reply-To: <558862@nixpkgs.nixlore.dev>
References: <558862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558862/commits/2cb2ee32e53662e81f59f5d7adf478c524e8e696
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfastjson/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libfastjson/package.nix b/pkgs/by-name/li/libfastjson/package.nix
index be26d83e895f..69bbb4cc9550 100644
--- a/pkgs/by-name/li/libfastjson/package.nix
+++ b/pkgs/by-name/li/libfastjson/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libfastjson";
-  version = "1.2304.0";
+  version = "1.2609.0";
 
   src = fetchFromGitHub {
     owner = "rsyslog";
     repo = "libfastjson";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WnM6lQjHz0n5BwWWZoDBavURokcaROXJW46RZen9vj4=";
+    hash = "sha256-X2V9yeObar7yE4dss/tW+l3QMnbI4lVl8KdZng1cSQ0=";
   };
 
   nativeBuildInputs = [
