From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owi: 0.2-unstable-2025-09-17 -> 0.2-unstable-2025-09-25
Date: Fri, 03 Oct 2025 04:41:47 +0000
Message-ID: <448138.patch.d5606bfb2337@nixpkgs.nixlore.dev>
In-Reply-To: <448138@nixpkgs.nixlore.dev>
References: <448138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448138/commits/d5606bfb2337d0e66dd552b7abb26c6987aa6499
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ow/owi/package.nix b/pkgs/by-name/ow/owi/package.nix
index 1c1a10370ab8..3554e91d8e4d 100644
--- a/pkgs/by-name/ow/owi/package.nix
+++ b/pkgs/by-name/ow/owi/package.nix
@@ -15,14 +15,14 @@ let
 in
 ocamlPackages.buildDunePackage rec {
   pname = "owi";
-  version = "0.2-unstable-2025-09-17";
+  version = "0.2-unstable-2025-09-25";
 
   src = fetchFromGitHub {
     owner = "ocamlpro";
     repo = "owi";
-    rev = "a0b11f9463a7f9dc8dd84f15405dd197b8fdc9ba";
+    rev = "3c5ea7f07bf0c530286870bfb37010e44b75677d";
     fetchSubmodules = true;
-    hash = "sha256-PQgXfFsaB9EwzHhxpvfCbnvppy0YHtcb6WB2kF5jz8Q=";
+    hash = "sha256-3YGNm60ro9DzjxnjRpE2b1fde4tCxo+y8DM8nS73Hwc=";
   };
 
   nativeBuildInputs = with ocamlPackages; [
