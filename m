From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-olm: 1.10.2 -> 1.11.0
Date: Tue, 08 Dec 2026 00:36:14 +0000
Message-ID: <599030.patch.555f8d560bc4@nixpkgs.nixlore.dev>
In-Reply-To: <599030@nixpkgs.nixlore.dev>
References: <599030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599030/commits/555f8d560bc44b1cd12b2fb1c7236fa803bb2ac1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fosrl-olm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-olm/package.nix b/pkgs/by-name/fo/fosrl-olm/package.nix
index 970518528ba8..fe5eaa0493dc 100644
--- a/pkgs/by-name/fo/fosrl-olm/package.nix
+++ b/pkgs/by-name/fo/fosrl-olm/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "olm";
-  version = "1.10.2";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "fosrl";
     repo = "olm";
     tag = finalAttrs.version;
-    hash = "sha256-Ggf0OJc0NECrWELIQqROEBfwINxNGVfXqeJya5js1Fc=";
+    hash = "sha256-5tutQhgXQJmUYaJCn0VS4b+BRj8+CMF+6EbpNT3cglk=";
   };
 
-  vendorHash = "sha256-Ep4aowzqaD9vZ9rObXZEtUSWpuzxEyonlOC8p8g5HhY=";
+  vendorHash = "sha256-dl/sRm9hNr/nvM3C7zPScMmOglfE3C0Yvb4KyaAP7Mo=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
