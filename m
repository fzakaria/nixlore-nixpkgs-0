From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] luksmeta: 9 -> 10
Date: Mon, 01 Dec 2025 13:43:38 +0000
Message-ID: <466816.patch.9b8dd8dc0d0b@nixpkgs.nixlore.dev>
In-Reply-To: <466816@nixpkgs.nixlore.dev>
References: <466816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466816/commits/9b8dd8dc0d0b49e8568479e0b45c7a45caaaa303
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-11568.

https://github.com/latchset/luksmeta/releases/tag/v10
(cherry picked from commit 12b91943b41c223e7c6be3897ebb7ff543c9f38b)
---
 pkgs/development/libraries/luksmeta/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/luksmeta/default.nix b/pkgs/development/libraries/luksmeta/default.nix
index 0968c5374a8f..85a74dd5de2e 100644
--- a/pkgs/development/libraries/luksmeta/default.nix
+++ b/pkgs/development/libraries/luksmeta/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "luksmeta";
-  version = "9";
+  version = "10";
 
   src = fetchFromGitHub {
     owner = "latchset";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "10nslwk7m1qwskd12c204ipa3cbad0q6fn0v084z2f7q6xxbkd2d";
+    repo = "luksmeta";
+    tag = "v${version}";
+    hash = "sha256-oasodAfUOgq2s0l+MIfCBTMo0ouXy73prVDnjLfMJA8=";
   };
 
   nativeBuildInputs = [
