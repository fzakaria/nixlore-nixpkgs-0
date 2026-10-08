From: "ezratweaver" <ezratweaver@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adw-bluetooth: 1.1.2 -> 1.2.0
Date: Thu, 08 Oct 2026 14:19:40 +0000
Message-ID: <571743.patch.ac2ea5bd9ff0@nixpkgs.nixlore.dev>
In-Reply-To: <571743@nixpkgs.nixlore.dev>
References: <571743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571743/commits/ac2ea5bd9ff0273d646766cf55270f0ab4b47ea6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 225aa7f39aec3e929340e66c702dafb26d0bd107)
---
 pkgs/by-name/ad/adw-bluetooth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adw-bluetooth/package.nix b/pkgs/by-name/ad/adw-bluetooth/package.nix
index 2052e675c892..0038311f4482 100644
--- a/pkgs/by-name/ad/adw-bluetooth/package.nix
+++ b/pkgs/by-name/ad/adw-bluetooth/package.nix
@@ -15,13 +15,13 @@
 }:
 
 let
-  version = "1.1.2";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "ezratweaver";
     repo = "adw-bluetooth";
     tag = version;
-    hash = "sha256-0rySzx03KeKeqtl0yrbnj/tVbpVPBAKDz+1qLQ5kZRc=";
+    hash = "sha256-UQg2pEmRfTOt6QKdiL1Z86SeGYJ/zZ4XM09l7F/4+UU=";
   };
 
   daemon = buildGoModule {
