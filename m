From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aaa: 2.1.0 -> 2.2.0
Date: Thu, 12 Nov 2026 00:55:23 +0000
Message-ID: <586979.patch.305d91d2a013@nixpkgs.nixlore.dev>
In-Reply-To: <586979@nixpkgs.nixlore.dev>
References: <586979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586979/commits/305d91d2a0136abb1a86fba11ac8491d1631e363
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aa/aaa/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aa/aaa/package.nix b/pkgs/by-name/aa/aaa/package.nix
index 64bf894ee5a4..466ab4f584a8 100644
--- a/pkgs/by-name/aa/aaa/package.nix
+++ b/pkgs/by-name/aa/aaa/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "aaa";
-  version = "2.1.0";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "asciimoth";
     repo = "aaa";
     tag = "${finalAttrs.version}";
-    sha256 = "sha256-z8PXkX6Bh3oD8tRf+tsLJHbx5wIz2mBYhJSEL88hBDc=";
+    sha256 = "sha256-LJjpxfSQ+R1oohqROacdT5YrkDyzXzeC/ExqkqSQDaA=";
   };
 
-  cargoHash = "sha256-dt3nbVS8i075O8m9x+FsDi3VeihVKVIV0wnPqyYUaIk=";
+  cargoHash = "sha256-FMarQiPAtPeo3XmGy9uXSLQsmnw2+uYhe/rJxUvp38w=";
 
   meta = {
     description = "Swiss Army knife for animated ascii art";
