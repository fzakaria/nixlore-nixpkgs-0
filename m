From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] prow: 0-unstable-2024-08-27 -> 0-unstable-2025-11-09
Date: Wed, 12 Nov 2025 14:46:59 +0000
Message-ID: <460953.patch.2040d1b2bedc@nixpkgs.nixlore.dev>
In-Reply-To: <460953@nixpkgs.nixlore.dev>
References: <460953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460953/commits/2040d1b2bedc9685fd30abfbf56fed9e083808d0
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kubernetes-sigs/prow/compare/195f38540f39dd3ec95ca2d7086487ec19922e61...98a0c9d48d175803e1c616b856f39362011abef3
---
 pkgs/by-name/pr/prow/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prow/package.nix b/pkgs/by-name/pr/prow/package.nix
index 4971b66ac639..33c831bf7619 100644
--- a/pkgs/by-name/pr/prow/package.nix
+++ b/pkgs/by-name/pr/prow/package.nix
@@ -8,18 +8,18 @@
 
 buildGoModule rec {
   pname = "prow";
-  version = "0-unstable-2024-08-27";
-  rev = "195f38540f39dd3ec95ca2d7086487ec19922e61";
+  version = "0-unstable-2025-11-09";
+  rev = "98a0c9d48d175803e1c616b856f39362011abef3";
 
   src = fetchFromGitHub {
     inherit rev;
 
     owner = "kubernetes-sigs";
     repo = "prow";
-    hash = "sha256-/OhlJdxPa4rTuT7XIklx8vxprbENfasJYwiJxD4CeXY=";
+    hash = "sha256-ypSIWTktqTzi/BIx2IqMhpwjPxz06YNCfryzY5PwdTs=";
   };
 
-  vendorHash = "sha256-bJ0P/rHp+0zB/Dtp3F3n4AN3xF/A5qoq3lCQVBK+L4w=";
+  vendorHash = "sha256-J/DQbAWKHQdE+V/uRuo6rAwGGpEq4OeV1NUpB27xJTg=";
 
   # doCheck = false;
 
