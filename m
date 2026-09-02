From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mandown: 1.1.0 -> 1.1.1
Date: Wed, 02 Sep 2026 07:08:42 +0000
Message-ID: <559026.patch.6c83f370a4fd@nixpkgs.nixlore.dev>
In-Reply-To: <559026@nixpkgs.nixlore.dev>
References: <559026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559026/commits/6c83f370a4fddce8e45d062ea81040493b5bcaab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mandown/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mandown/package.nix b/pkgs/by-name/ma/mandown/package.nix
index 5b9208d83e25..0b556098db39 100644
--- a/pkgs/by-name/ma/mandown/package.nix
+++ b/pkgs/by-name/ma/mandown/package.nix
@@ -6,14 +6,14 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mandown";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-a+1tm9YlBuroTtgCL0nTjASaPiJHif89pRH0CWw7RjM=";
+    hash = "sha256-Gxvtslik93BxGG1L+r6f/L2Vt3MkzMJFWy5wJSEqcCI=";
   };
 
-  cargoHash = "sha256-ZyjoAvsqUyHgfEsG3+CvJatmBt0AJ2ga6HRJ8Y7her0=";
+  cargoHash = "sha256-1NrfQBXOROla74iTA1AQndgfEA6YWPurnC1Odc7pdQU=";
 
   passthru.updateScript = nix-update-script { };
 
