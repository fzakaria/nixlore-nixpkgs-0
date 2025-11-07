From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentimelineio: 0.17.0 -> 0.18.1
Date: Fri, 07 Nov 2025 14:17:05 +0000
Message-ID: <459470.patch.878d8e287ee0@nixpkgs.nixlore.dev>
In-Reply-To: <459470@nixpkgs.nixlore.dev>
References: <459470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459470/commits/878d8e287ee0c0d8364dac6ed7a86099d7fe50b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentimelineio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opentimelineio/package.nix b/pkgs/by-name/op/opentimelineio/package.nix
index d309537ed0ce..bdb239cb635b 100644
--- a/pkgs/by-name/op/opentimelineio/package.nix
+++ b/pkgs/by-name/op/opentimelineio/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "opentimelineio";
-  version = "0.17.0";
+  version = "0.18.1";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "OpenTimelineIO";
     rev = "v${version}";
-    hash = "sha256-53KXjbhHxuEtu6iRGWrirvFamuZ/WbOTcKCfs1iqKmM=";
+    hash = "sha256-PEqQraLx6wiJecytp37q15VayOn2fvaSlOeLs3qrRqo=";
   };
 
   nativeBuildInputs = [
