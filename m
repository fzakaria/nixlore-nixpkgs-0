From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdatachannel: 0.24.7 -> 0.25.0
Date: Wed, 02 Dec 2026 07:05:37 +0000
Message-ID: <596455.patch.69042159abd4@nixpkgs.nixlore.dev>
In-Reply-To: <596455@nixpkgs.nixlore.dev>
References: <596455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596455/commits/69042159abd4de199c26901de87de00606319e0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdatachannel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdatachannel/package.nix b/pkgs/by-name/li/libdatachannel/package.nix
index 5f65bd1e0869..4afbd804e92a 100644
--- a/pkgs/by-name/li/libdatachannel/package.nix
+++ b/pkgs/by-name/li/libdatachannel/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdatachannel";
-  version = "0.24.7";
+  version = "0.25.0";
 
   src = fetchFromGitHub {
     owner = "paullouisageneau";
     repo = "libdatachannel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EcyLDprMGc36j8rwkfzU1evjyPFiCu4IhwfEhYZhZD8=";
+    hash = "sha256-DIxQ/734zcLiZr435m326vhKXd1/ivbXPX8zzIO72N8=";
   };
 
   outputs = [
