From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dprint: 0.55.2 -> 0.56.1
Date: Thu, 22 Oct 2026 13:17:51 +0000
Message-ID: <577367.patch.bf566ba06f80@nixpkgs.nixlore.dev>
In-Reply-To: <577367@nixpkgs.nixlore.dev>
References: <577367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577367/commits/bf566ba06f8062b5fc9d3be0983b742180b24606
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c8aee94da9699dd5e90bdc54e332dac09cbd617e)
---
 pkgs/by-name/dp/dprint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
index 4af408029750..36ca3736ca46 100644
--- a/pkgs/by-name/dp/dprint/package.nix
+++ b/pkgs/by-name/dp/dprint/package.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dprint";
-  version = "0.55.2";
+  version = "0.56.1";
 
   # Prefer repository rather than crate here
   #   - They have Cargo.lock in the repository
@@ -21,10 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "dprint";
     repo = "dprint";
     tag = finalAttrs.version;
-    hash = "sha256-80YdmDyyofBoHhLcldI9l1chpI6NKScyLQneJ068q/U=";
+    hash = "sha256-jvNI9GgRzVASaMYlQhCdhsK+4WdDEAgjBPaGpT/5ux4=";
   };
 
-  cargoHash = "sha256-b6N4cKzsYRJEhvxVAtc+kfQJeDJMD7IpkGm14e9Icuo=";
+  cargoHash = "sha256-Z6IC/nQ3A0E8tFtldMnNuoWpLZwBz0lxRAF6L5vwfUo=";
 
   nativeBuildInputs = [ installShellFiles ];
 
