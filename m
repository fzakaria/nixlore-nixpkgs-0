From: "Simon Schoeters" <b2282e9d-46e8-4ec4-946a-b6ad84078b1c@astil.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kgeotag: 1.8.0-unstable-2025-11-01 -> 2.0.0
Date: Fri, 04 Dec 2026 12:55:17 +0000
Message-ID: <597491.patch.16cae1d6e82e@nixpkgs.nixlore.dev>
In-Reply-To: <597491@nixpkgs.nixlore.dev>
References: <597491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597491/commits/16cae1d6e82e0f5b1038708f7a589ad653c61bfd
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kg/kgeotag/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/kg/kgeotag/package.nix b/pkgs/by-name/kg/kgeotag/package.nix
index b11fa84cf395..66cf4e59a1ac 100644
--- a/pkgs/by-name/kg/kgeotag/package.nix
+++ b/pkgs/by-name/kg/kgeotag/package.nix
@@ -7,16 +7,16 @@
   qt6,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "kgeotag";
-  version = "1.8.0-unstable-2025-11-01";
+  version = "2.0.0";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     repo = "kgeotag";
     owner = "graphics";
-    rev = "879418eb57e96beb5be3e3a69d0bab2b666b7c7f";
-    hash = "sha256-RFC8UMrURn2vsTRjPFyLNlsep/PWRadkRkS7aFtTlKE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-u/5449cOOn7yoD1a2wd64es0AGaUOVrD9GIUzWecbc0=";
   };
 
   nativeBuildInputs = [
@@ -39,4 +39,4 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ cimm ];
     mainProgram = "kgeotag";
   };
-}
+})
