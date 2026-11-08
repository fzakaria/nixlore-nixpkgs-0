From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irods: 5.0.2 -> 5.1.0
Date: Sun, 08 Nov 2026 21:37:35 +0000
Message-ID: <585128.patch.0f43e7692ee3@nixpkgs.nixlore.dev>
In-Reply-To: <585128@nixpkgs.nixlore.dev>
References: <585128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585128/commits/0f43e7692ee3fd6618290f89e9900df5f31fe99d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irods/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ir/irods/package.nix b/pkgs/by-name/ir/irods/package.nix
index bee151186570..1d0ea00538cb 100644
--- a/pkgs/by-name/ir/irods/package.nix
+++ b/pkgs/by-name/ir/irods/package.nix
@@ -22,13 +22,13 @@
 
 llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "irods";
-  version = "5.0.2";
+  version = "5.1.0";
 
   src = fetchFromGitHub {
     owner = "irods";
     repo = "irods";
     tag = finalAttrs.version;
-    hash = "sha256-gYwuXWRf5MZv3CTUq/RDlU9Ekbw4jZJmSgWRBKqdKJo=";
+    hash = "sha256-+PEQTMiKuCcuP8/n3fMO8HtiZQuqMUES/OqgeaF1zQ0=";
   };
 
   nativeBuildInputs = [
