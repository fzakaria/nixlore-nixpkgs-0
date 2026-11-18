From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starlark-rust: 0.14.0 -> 0.14.2
Date: Wed, 18 Nov 2026 14:10:09 +0000
Message-ID: <589928.patch.a39d55af314f@nixpkgs.nixlore.dev>
In-Reply-To: <589928@nixpkgs.nixlore.dev>
References: <589928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589928/commits/a39d55af314fe634597c14b9728fb8a6083a7742
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starlark-rust/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/starlark-rust/package.nix b/pkgs/by-name/st/starlark-rust/package.nix
index 0425af1484bf..667f2547867a 100644
--- a/pkgs/by-name/st/starlark-rust/package.nix
+++ b/pkgs/by-name/st/starlark-rust/package.nix
@@ -7,15 +7,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "starlark-rust";
-  version = "0.14.0";
+  version = "0.14.2";
 
   src = fetchCrate {
     pname = "starlark_bin";
     inherit (finalAttrs) version;
-    hash = "sha256-uNhMtBpfkTQdWNyjklP6NC3aXwXqH23PN4MWOjaR49w=";
+    hash = "sha256-2Fqy/ZyL45NasK5iMuJVG+2J7HUQ7UlXNfdKuuCKnJk=";
   };
 
-  cargoHash = "sha256-1x0QESkxze/MP7/E0whPwx3zSv+JC2OH7pz5adO1JFk=";
+  cargoHash = "sha256-FYzDYs/c/7T4RHnSqOImOIoS1uxXZpfOcUrrP3tMJFY=";
 
   buildInputs = [ sqlite ];
 
