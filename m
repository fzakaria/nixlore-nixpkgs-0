From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luksmeta: 9 -> 10
Date: Sun, 02 Nov 2025 10:07:50 +0000
Message-ID: <457758.patch.12b91943b41c@nixpkgs.nixlore.dev>
In-Reply-To: <457758@nixpkgs.nixlore.dev>
References: <457758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457758/commits/12b91943b41c223e7c6be3897ebb7ff543c9f38b
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-11568.

https://github.com/latchset/luksmeta/releases/tag/v10
---
 pkgs/development/libraries/luksmeta/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/luksmeta/default.nix b/pkgs/development/libraries/luksmeta/default.nix
index d9f065fcff48..85a74dd5de2e 100644
--- a/pkgs/development/libraries/luksmeta/default.nix
+++ b/pkgs/development/libraries/luksmeta/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "luksmeta";
-  version = "9";
+  version = "10";
 
   src = fetchFromGitHub {
     owner = "latchset";
     repo = "luksmeta";
-    rev = "v${version}";
-    sha256 = "10nslwk7m1qwskd12c204ipa3cbad0q6fn0v084z2f7q6xxbkd2d";
+    tag = "v${version}";
+    hash = "sha256-oasodAfUOgq2s0l+MIfCBTMo0ouXy73prVDnjLfMJA8=";
   };
 
   nativeBuildInputs = [
