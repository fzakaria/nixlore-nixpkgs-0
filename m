From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmdbctl: 1.5.2 -> 1.5.3
Date: Sun, 15 Nov 2026 08:39:00 +0000
Message-ID: <588516.patch.7740bb30abf3@nixpkgs.nixlore.dev>
In-Reply-To: <588516@nixpkgs.nixlore.dev>
References: <588516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588516/commits/7740bb30abf30fe582f4ab6c96fdb03e6d4f6c10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmdbctl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mm/mmdbctl/package.nix b/pkgs/by-name/mm/mmdbctl/package.nix
index 8e59ceb60b2f..c75335f6423f 100644
--- a/pkgs/by-name/mm/mmdbctl/package.nix
+++ b/pkgs/by-name/mm/mmdbctl/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule rec {
   pname = "mmdbctl";
-  version = "1.5.2";
+  version = "1.5.3";
 
   src = fetchFromGitHub {
     owner = "ipinfo";
     repo = "mmdbctl";
     tag = "mmdbctl-${version}";
-    hash = "sha256-PGPI/57DhRKKvjOrwlrKorj5KMWG8eHq28ij0F7Fgnw=";
+    hash = "sha256-TkeMSqsHB1AVU0KPhIWW22ecANLhaMxCkA0Wfat/wkQ=";
   };
 
   vendorHash = "sha256-vWb0K79p6F2r/qUgVDh9BBaKix2VM6hv4sK9oHIrHT4=";
