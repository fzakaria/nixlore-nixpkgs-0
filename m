From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] extra-container: 0.13 -> 0.14
Date: Mon, 22 Dec 2025 12:00:07 +0000
Message-ID: <473264.patch.776e0a870f72@nixpkgs.nixlore.dev>
In-Reply-To: <473264@nixpkgs.nixlore.dev>
References: <473264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473264/commits/776e0a870f72b6ede830588356a64ca8c9f11fe3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c7ba3638b5396b403963a51625304cc9df374973)
---
 pkgs/by-name/ex/extra-container/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/extra-container/package.nix b/pkgs/by-name/ex/extra-container/package.nix
index 721d9d9e0312..b3c1fef27393 100644
--- a/pkgs/by-name/ex/extra-container/package.nix
+++ b/pkgs/by-name/ex/extra-container/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "extra-container";
-  version = "0.13";
+  version = "0.14";
 
   src = fetchFromGitHub {
     owner = "erikarvstedt";
     repo = "extra-container";
     rev = version;
-    hash = "sha256-vgh3TqfkFdnPxREBedw4MQehIDc3N8YyxBOB45n+AvU=";
+    hash = "sha256-XGp4HHH6D6ZKiO5RnMzqYJYnZB538EnEflvlTsOKpvo=";
   };
 
   buildCommand = ''
