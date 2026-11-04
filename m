From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmdbctl: 1.5.1 -> 1.5.2
Date: Wed, 04 Nov 2026 06:02:57 +0000
Message-ID: <583008.patch.c7a6a106a85b@nixpkgs.nixlore.dev>
In-Reply-To: <583008@nixpkgs.nixlore.dev>
References: <583008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583008/commits/c7a6a106a85b41c691005d47d59ca45e1ed16fc3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit abd59d1d39f241b37aa0d2319de2e9ab990c501c)
---
 pkgs/by-name/mm/mmdbctl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mm/mmdbctl/package.nix b/pkgs/by-name/mm/mmdbctl/package.nix
index 3a60b7ceefeb..8e59ceb60b2f 100644
--- a/pkgs/by-name/mm/mmdbctl/package.nix
+++ b/pkgs/by-name/mm/mmdbctl/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule rec {
   pname = "mmdbctl";
-  version = "1.5.1";
+  version = "1.5.2";
 
   src = fetchFromGitHub {
     owner = "ipinfo";
     repo = "mmdbctl";
     tag = "mmdbctl-${version}";
-    hash = "sha256-5b7iHeR93afErMZLKbHVgDGVNHjK/QoUDhsX4v1vl8A=";
+    hash = "sha256-PGPI/57DhRKKvjOrwlrKorj5KMWG8eHq28ij0F7Fgnw=";
   };
 
   vendorHash = "sha256-vWb0K79p6F2r/qUgVDh9BBaKix2VM6hv4sK9oHIrHT4=";
