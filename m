From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocserv: 1.4.0 -> 1.4.1
Date: Sun, 01 Mar 2026 13:31:10 +0000
Message-ID: <495517.patch.925c3b91a4e5@nixpkgs.nixlore.dev>
In-Reply-To: <495517@nixpkgs.nixlore.dev>
References: <495517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495517/commits/925c3b91a4e5e6bbc2bf3826151a6d0832bbc584
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocserv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/ocserv/package.nix b/pkgs/by-name/oc/ocserv/package.nix
index 2307783c2265..d8adf9c6105b 100644
--- a/pkgs/by-name/oc/ocserv/package.nix
+++ b/pkgs/by-name/oc/ocserv/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ocserv";
-  version = "1.4.0";
+  version = "1.4.1";
 
   src = fetchFromGitLab {
     owner = "openconnect";
     repo = "ocserv";
     tag = finalAttrs.version;
-    hash = "sha256-u6gk1foCmx88iw7vMB9If0zHpd1xpzGsfHx2SxgXSX0=";
+    hash = "sha256-CaMUQd4J4g9gPWfJyUqO+IVFE1O3LjiODxFkDXSm9io=";
   };
 
   nativeBuildInputs = [
