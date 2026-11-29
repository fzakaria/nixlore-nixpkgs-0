From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentrack: 2026.1.0-unstable-2026-10-30 -> 2026.1.0-unstable-2026-11-25
Date: Sun, 29 Nov 2026 19:39:04 +0000
Message-ID: <595188.patch.5fa19b8ee0ab@nixpkgs.nixlore.dev>
In-Reply-To: <595188@nixpkgs.nixlore.dev>
References: <595188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595188/commits/5fa19b8ee0abc6f13df21f06846a8b4f895fa1f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentrack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index fcf112c82a86..ca533bf88746 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -29,13 +29,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentrack";
-  version = "2026.1.0-unstable-2026-10-30";
+  version = "2026.1.0-unstable-2026-11-25";
 
   src = fetchFromGitHub {
     owner = "opentrack";
     repo = "opentrack";
-    rev = "5a3e7fee049d299b857f2100b92c6a68c97f6d9a";
-    hash = "sha256-EkXA/5uO5Q/L90LM2C95IUjtWDOpMdtQ0N2C7PByHrI=";
+    rev = "5159fc34be5dabf2a7be5a7c07f3904cdfde27e7";
+    hash = "sha256-mQmd04yp0lIuy+L4xV9ctg4Ys/5S1hAcPkFq4/3jY74=";
     fetchSubmodules = true;
   };
 
