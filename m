From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niks3: 1.17.0 -> 1.17.1
Date: Thu, 12 Nov 2026 11:53:33 +0000
Message-ID: <587155.patch.6c01c4d651bc@nixpkgs.nixlore.dev>
In-Reply-To: <587155@nixpkgs.nixlore.dev>
References: <587155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587155/commits/6c01c4d651bc4d14e8e0175ab3eff318c8742681
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Mic92/niks3/compare/v1.17.0...v1.17.1

Changelog: https://github.com/Mic92/niks3/releases/tag/v1.17.1
---
 pkgs/by-name/ni/niks3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/niks3/package.nix b/pkgs/by-name/ni/niks3/package.nix
index 8197e4c66e6e..9fcbec0fe850 100644
--- a/pkgs/by-name/ni/niks3/package.nix
+++ b/pkgs/by-name/ni/niks3/package.nix
@@ -9,14 +9,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "niks3";
-  version = "1.17.0";
+  version = "1.17.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "niks3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WIJO+6eoNAEMtOoBz6+7NMMsRfqOgGSiKWmrqiusB28=";
+    hash = "sha256-yChquUsnIzRAsFg8fti4jw/4WxUc4xTJfs0BrZfcTHE=";
   };
 
   vendorHash = "sha256-DnEu6ixAqZOPNoDy3gs4XdyXhuf4l8QUx4xlqN7Lj0c=";
