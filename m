From: "Haakon Meihack" <haakon.meihack@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openfx: 1.4 -> 1.5.1
Date: Mon, 20 Jul 2026 18:48:23 +0000
Message-ID: <543939.patch.c1f5530a1c32@nixpkgs.nixlore.dev>
In-Reply-To: <543939@nixpkgs.nixlore.dev>
References: <543939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543939/commits/c1f5530a1c325f21e786e7c562b249af0300c4d4
X-GitHub-Login: programmerHaaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See
https://github.com/AcademySoftwareFoundation/openfx/releases#release-OFX_Release_1.5.1
for release notes
---
 pkgs/by-name/op/openfx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openfx/package.nix b/pkgs/by-name/op/openfx/package.nix
index 16aab8c28382..286f2adee795 100644
--- a/pkgs/by-name/op/openfx/package.nix
+++ b/pkgs/by-name/op/openfx/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation {
   pname = "openfx";
-  version = "1.4";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "openfx";
-    rev = "OFX_Release_1_4_TAG";
-    sha256 = "0k9ggzr6bisn77mipjfvawg3mv4bz50b63v8f7w1jhldi1sfy548";
+    rev = "OFX_Release_1.5.1";
+    hash = "sha256-qiY5klmGDiU9cqjfNdFsCcNqSBwV0dVZB2ZIsElRBD4=";
   };
 
   outputs = [
