From: =?utf-8?q?Doru_Bl=C3=A2nzeanu?= <dblnz@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatbuffers: 25.2.10 -> 25.9.23
Date: Mon, 03 Nov 2025 13:08:02 +0000
Message-ID: <458093.patch.abe5c0c0742d@nixpkgs.nixlore.dev>
In-Reply-To: <458093@nixpkgs.nixlore.dev>
References: <458093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458093/commits/abe5c0c0742d46a1bc715db7029bbcce64795b16
X-GitHub-Login: dblnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Doru Blânzeanu <dblnz@pm.me>
---
 pkgs/development/libraries/flatbuffers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/flatbuffers/default.nix b/pkgs/development/libraries/flatbuffers/default.nix
index 7756fd79422e..d9d48f3edd8b 100644
--- a/pkgs/development/libraries/flatbuffers/default.nix
+++ b/pkgs/development/libraries/flatbuffers/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "flatbuffers";
-  version = "25.2.10";
+  version = "25.9.23";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "flatbuffers";
     rev = "v${version}";
-    hash = "sha256-u5AVjbep3iWwGNXLrkPJUnF8SbmIXlHOYoy3NIlUl/E=";
+    hash = "sha256-A9nWfgcuVW3x9MDFeviCUK/oGcWJQwadI8LqNR8BlQw=";
   };
 
   nativeBuildInputs = [
