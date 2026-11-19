From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niks3: 1.17.1 -> 1.18.0
Date: Thu, 19 Nov 2026 12:16:20 +0000
Message-ID: <590405.patch.c3756b803229@nixpkgs.nixlore.dev>
In-Reply-To: <590405@nixpkgs.nixlore.dev>
References: <590405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590405/commits/c3756b8032297703ce720dbd33b9f3b10d5601c9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Mic92/niks3/compare/v1.17.1...v1.18.0

Changelog: https://github.com/Mic92/niks3/releases/tag/v1.18.0
---
 pkgs/by-name/ni/niks3/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/niks3/package.nix b/pkgs/by-name/ni/niks3/package.nix
index 9fcbec0fe850..58b97f467a23 100644
--- a/pkgs/by-name/ni/niks3/package.nix
+++ b/pkgs/by-name/ni/niks3/package.nix
@@ -9,17 +9,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "niks3";
-  version = "1.17.1";
+  version = "1.18.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "niks3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yChquUsnIzRAsFg8fti4jw/4WxUc4xTJfs0BrZfcTHE=";
+    hash = "sha256-QVyM2INwcmj9pEenKVBFGs19n34hKzfw+A6QeFaHPNk=";
   };
 
-  vendorHash = "sha256-DnEu6ixAqZOPNoDy3gs4XdyXhuf4l8QUx4xlqN7Lj0c=";
+  vendorHash = "sha256-rwmSuiEkrLe7N81FdVQkq70tZWlR9bETdT8s5Qw9Mhc=";
 
   subPackages = [
     "cmd/niks3"
