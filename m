From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flash-attn-4: 4.0.0.beta37 -> 4.0.0.beta38
Date: Thu, 05 Nov 2026 09:34:20 +0000
Message-ID: <583538.patch.a1b9f4a77d46@nixpkgs.nixlore.dev>
In-Reply-To: <583538@nixpkgs.nixlore.dev>
References: <583538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583538/commits/a1b9f4a77d46e3b42a7e36b5b0c4197761b84630
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flash-attn-4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flash-attn-4/default.nix b/pkgs/development/python-modules/flash-attn-4/default.nix
index 129e53a352ac..1f25c55b40e7 100644
--- a/pkgs/development/python-modules/flash-attn-4/default.nix
+++ b/pkgs/development/python-modules/flash-attn-4/default.nix
@@ -21,7 +21,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "flash-attn-4";
-  version = "4.0.0.beta37";
+  version = "4.0.0.beta38";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Dao-AILab";
     repo = "flash-attention";
     tag = "fa4-v${finalAttrs.version}";
-    hash = "sha256-RPDCq1CBsJTvEFZLNmeYYQHxjM2xIW3RbTVtJMGeKaE=";
+    hash = "sha256-15pwTj4SSFyLnrod13HIKPJRdSZAelvTvxH0kmOD7Z8=";
   };
 
   # FA4 is a separate distribution shipped under flash_attn/cute/ with its own pyproject.toml.
