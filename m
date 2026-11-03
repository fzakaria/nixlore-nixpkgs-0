From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmdbctl: 1.5.1 -> 1.5.2
Date: Tue, 03 Nov 2026 11:45:31 +0000
Message-ID: <582651.patch.abd59d1d39f2@nixpkgs.nixlore.dev>
In-Reply-To: <582651@nixpkgs.nixlore.dev>
References: <582651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582651/commits/abd59d1d39f241b37aa0d2319de2e9ab990c501c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
