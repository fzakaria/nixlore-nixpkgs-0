From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podofo: 1.1.2 -> 1.1.3
Date: Thu, 19 Nov 2026 10:07:52 +0000
Message-ID: <590316.patch.157c87ced079@nixpkgs.nixlore.dev>
In-Reply-To: <590316@nixpkgs.nixlore.dev>
References: <590316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590316/commits/157c87ced079807fb9d9c9ea5be7a542e3597506
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6f279a287465956656fee6c314f26936106ca8d7)
---
 pkgs/by-name/po/podofo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/podofo/package.nix b/pkgs/by-name/po/podofo/package.nix
index bc5d020d1fa9..d6f5c27d0520 100644
--- a/pkgs/by-name/po/podofo/package.nix
+++ b/pkgs/by-name/po/podofo/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "podofo";
-  version = "1.1.2";
+  version = "1.1.3";
 
   src = fetchFromGitHub {
     owner = "podofo";
     repo = "podofo";
     rev = finalAttrs.version;
-    hash = "sha256-DnFmqbGpeACwpib+my1Np4USBA6SBmG6QWmscOSqN5k=";
+    hash = "sha256-B8hEPbtwcdz95Oe6tPEyfXsLOt/trzwwMqDugpEp1L8=";
   };
 
   outputs = [
