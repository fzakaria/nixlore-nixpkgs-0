From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opentimelineio: 0.17.0 -> 0.18.1
Date: Thu, 27 Nov 2025 14:54:10 +0000
Message-ID: <465632.patch.e4e32a86017f@nixpkgs.nixlore.dev>
In-Reply-To: <465632@nixpkgs.nixlore.dev>
References: <465632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465632/commits/e4e32a86017ff0329881aecea9bebbbab11e3aa7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AcademySoftwareFoundation/OpenTimelineIO/compare/v0.17.0...v0.18.1
(cherry picked from commit b6fa9a24d127a02b472fb8a9f7d870576a52c195)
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
