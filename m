From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] subtitleeditor: unstable-2019-11-30 -> 0.55.0
Date: Mon, 13 Oct 2025 01:48:05 +0000
Message-ID: <451524.patch.84b078e51903@nixpkgs.nixlore.dev>
In-Reply-To: <451524@nixpkgs.nixlore.dev>
References: <451524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451524/commits/84b078e51903fdb515ac821e0ffe2b22724b21ac
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First release in seven years, much more recent than the unstable.
---
 pkgs/by-name/su/subtitleeditor/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/su/subtitleeditor/package.nix b/pkgs/by-name/su/subtitleeditor/package.nix
index b2cf3e5b4da8..7676ad413f57 100644
--- a/pkgs/by-name/su/subtitleeditor/package.nix
+++ b/pkgs/by-name/su/subtitleeditor/package.nix
@@ -19,15 +19,15 @@
   wrapGAppsHook3,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "subtitleeditor";
-  version = "unstable-2019-11-30";
+  version = "0.55.0";
 
   src = fetchFromGitHub {
     owner = "subtitleeditor";
     repo = "subtitleeditor";
-    rev = "4c215f4cff4483c44361a2f1d45efc4c6670787f";
-    sha256 = "sha256-1Q1nd3GJ6iDGQv4SM2S1ehVW6kPdbqTn8KTtTb0obiQ=";
+    tag = finalAttrs.version;
+    hash = "sha256-jhKewfhJ97zxUPp1P2twmgNkMQa/hi2ZZZ8mOFcCOlQ=";
   };
 
   nativeBuildInputs = [
@@ -77,4 +77,4 @@ stdenv.mkDerivation {
     maintainers = [ lib.maintainers.plcplc ];
     mainProgram = "subtitleeditor";
   };
-}
+})
