From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libstatgrab: 0.92.1 -> 0.92.2
Date: Thu, 26 Nov 2026 01:02:20 +0000
Message-ID: <593372.patch.b042e6ae6b84@nixpkgs.nixlore.dev>
In-Reply-To: <593372@nixpkgs.nixlore.dev>
References: <593372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593372/commits/b042e6ae6b84a338c5bbd7b5abd9add71b5c1ca1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libstatgrab/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libstatgrab/package.nix b/pkgs/by-name/li/libstatgrab/package.nix
index fa1662962ffc..c95f42fc0208 100644
--- a/pkgs/by-name/li/libstatgrab/package.nix
+++ b/pkgs/by-name/li/libstatgrab/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libstatgrab";
-  version = "0.92.1";
+  version = "0.92.2";
 
   src = fetchurl {
     url = "https://ftp.i-scream.org/pub/i-scream/libstatgrab/libstatgrab-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-VoiqSmhVR9cXSoo3PqnY7pJ+dm48wwK97jRSPCxdbBE=";
+    sha256 = "sha256-/1WfzU2nWkAjr5hsAsUq1R1LaK6D/AyMRhAmEmqOvvo=";
   };
 
   buildInputs = lib.optional withSaidar ncurses;
