From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcerf: 3.8 -> 3.9
Date: Fri, 30 Oct 2026 06:51:59 +0000
Message-ID: <580816.patch.86ee3b9dbc0c@nixpkgs.nixlore.dev>
In-Reply-To: <580816@nixpkgs.nixlore.dev>
References: <580816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580816/commits/86ee3b9dbc0c6afafd6b40659c5c1820b1b750d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcerf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcerf/package.nix b/pkgs/by-name/li/libcerf/package.nix
index 594e4ff695fb..659e681b161f 100644
--- a/pkgs/by-name/li/libcerf/package.nix
+++ b/pkgs/by-name/li/libcerf/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcerf";
-  version = "3.8";
+  version = "3.9";
 
   src = fetchFromGitLab {
     domain = "jugit.fz-juelich.de";
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "lib";
     repo = "cerf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G0a79i9EqUSoVq2ngdNqqCodTh3AG4apR3t8lqRP4lk=";
+    hash = "sha256-MAndsyAZNmSXCJyL6gk/lI/iXxh9bSdpiBVbjA+39K8=";
   };
 
   nativeBuildInputs = [
