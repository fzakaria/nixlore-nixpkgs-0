From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] commonsDaemon: 1.4.1 -> 1.5.1
Date: Sun, 30 Nov 2025 00:46:53 +0000
Message-ID: <466429.patch.39b4dd4698db@nixpkgs.nixlore.dev>
In-Reply-To: <466429@nixpkgs.nixlore.dev>
References: <466429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466429/commits/39b4dd4698dbcf959877c4dfbb602153b8502df7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commonsDaemon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/commonsDaemon/package.nix b/pkgs/by-name/co/commonsDaemon/package.nix
index f59e5da48daa..d20f3855031c 100644
--- a/pkgs/by-name/co/commonsDaemon/package.nix
+++ b/pkgs/by-name/co/commonsDaemon/package.nix
@@ -5,12 +5,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.4.1";
+  version = "1.5.1";
   pname = "commons-daemon";
 
   src = fetchurl {
     url = "mirror://apache/commons/daemon/binaries/commons-daemon-${finalAttrs.version}-bin.tar.gz";
-    sha256 = "sha256-pfKrZ3duDz5wKTn3+SM+ye3UNN129VWCPOeI7JSuYts=";
+    hash = "sha256-pw+2L45wlKKtN0qKkihfbOyP+m9+kEHGdJ2WsovcxlY=";
   };
 
   installPhase = ''
