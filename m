From: "Nicholas Malcolm" <bubylou@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add bubylou
Date: Sat, 06 Jun 2026 07:15:39 +0000
Message-ID: <528680.patch.f4a29156bec3@nixpkgs.nixlore.dev>
In-Reply-To: <528680@nixpkgs.nixlore.dev>
References: <528680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528680/commits/f4a29156bec3a3761a8e49cc581806fce4489476
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 67cb8deea1a62d5b13da4b5a90c9ea3091c5d3e3)
---
 maintainers/maintainer-list.nix          | 7 +++++++
 pkgs/by-name/vi/vintagestory/package.nix | 1 +
 2 files changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 573961b9e211..0ffb3f3bd9ae 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4156,6 +4156,13 @@
     githubId = 30717258;
     name = "bubblepipe";
   };
+  bubylou = {
+    email = "bubylou@pm.me";
+    matrix = "@bubylou:matrix.org";
+    github = "bubylou";
+    githubId = 3878640;
+    name = "Nicholas Malcolm";
+  };
   buckley310 = {
     email = "sean.bck@gmail.com";
     matrix = "@buckley310:matrix.org";
diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index 6506abe69ead..c8828798bbbb 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -137,6 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
       artturin
       gigglesquid
       dtomvan
+      bubylou
     ];
     mainProgram = "vintagestory";
   };
