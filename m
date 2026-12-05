From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ku: 0.13.0 -> 0.14.0
Date: Sat, 05 Dec 2026 16:00:30 +0000
Message-ID: <597990.patch.ac917fb64751@nixpkgs.nixlore.dev>
In-Reply-To: <597990@nixpkgs.nixlore.dev>
References: <597990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597990/commits/ac917fb64751632b3ce20a246726cb7a566a223e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/ku/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/ku/package.nix b/pkgs/by-name/ku/ku/package.nix
index 8bc8895ddc7e..afee346d66b8 100644
--- a/pkgs/by-name/ku/ku/package.nix
+++ b/pkgs/by-name/ku/ku/package.nix
@@ -8,14 +8,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "ku";
-  version = "0.13.0";
+  version = "0.14.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bjarneo";
     repo = "ku";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ksp/1xB0liVxFKYXbP1tgzo4DE+WOCzt+bQziTgYjtc=";
+    hash = "sha256-BQf+G0njcRlzvAJiyVfbuyTXAYgmbDlH7+3/lnP/eMA=";
   };
 
   vendorHash = "sha256-x7O2/uKnIIFDr8WK0ej3FJiIGxN5Fq5Czqrv4OJ5A44=";
