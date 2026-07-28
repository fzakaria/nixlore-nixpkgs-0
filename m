From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] witness: 0.11.0 -> 0.12.0
Date: Tue, 28 Jul 2026 19:24:23 +0000
Message-ID: <546797.patch.d71b4736cac5@nixpkgs.nixlore.dev>
In-Reply-To: <546797@nixpkgs.nixlore.dev>
References: <546797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546797/commits/d71b4736cac53416b1de0b5bf3417b9100729b9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/witness/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/witness/package.nix b/pkgs/by-name/wi/witness/package.nix
index 020621f69297..51dddd91b284 100644
--- a/pkgs/by-name/wi/witness/package.nix
+++ b/pkgs/by-name/wi/witness/package.nix
@@ -12,15 +12,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "witness";
-  version = "0.11.0";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "in-toto";
     repo = "witness";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-KdTKzBATux5QgSPd0qQBVZq0oZsDyLWhQtg+O/OFevM=";
+    sha256 = "sha256-HCSaNK6zYyqH9c+NrYrgdlMcnwvg2WUrgBpo0MlbgIg=";
   };
-  vendorHash = "sha256-wog0BwJSHJxa+YFEMiCr6Cg1cQL50fSiqI3AyJ44xiU=";
+  vendorHash = "sha256-TFklnNeXRQBWegKxbAMJnxWn5FTgsJSiwAShOn9co/s=";
 
   nativeBuildInputs = [ installShellFiles ];
 
