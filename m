From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knobkraft-orm: 2.7.1 -> 2.7.2
Date: Sun, 30 Nov 2025 22:15:43 +0000
Message-ID: <466676.patch.6cf1aa32e069@nixpkgs.nixlore.dev>
In-Reply-To: <466676@nixpkgs.nixlore.dev>
References: <466676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466676/commits/6cf1aa32e069a73b3924af10b99abf8bac61ae29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knobkraft-orm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kn/knobkraft-orm/package.nix b/pkgs/by-name/kn/knobkraft-orm/package.nix
index 1d69c9dd07a3..c33071a73b34 100644
--- a/pkgs/by-name/kn/knobkraft-orm/package.nix
+++ b/pkgs/by-name/kn/knobkraft-orm/package.nix
@@ -37,14 +37,14 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "KnobKraft-orm";
 
-  version = "2.7.1";
+  version = "2.7.2";
 
   src = fetchFromGitHub {
     owner = "christofmuc";
     repo = "knobkraft-orm";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-dOgPq4r2IvKDPhhV/LWRfGeeFckN5ZUeee/T6QNfCtw=";
+    hash = "sha256-1mPeiey0hbJmg5k9R06wnDIGDDxbOfRixQ0zoFa4zYA=";
   };
 
   nativeBuildInputs = [
