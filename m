From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansel: 0-unstable-2026-05-08 -> 0-unstable-2026-05-26
Date: Mon, 18 May 2026 11:26:06 +0000
Message-ID: <521544.patch.fc6fef42e5ef@nixpkgs.nixlore.dev>
In-Reply-To: <521544@nixpkgs.nixlore.dev>
References: <521544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521544/commits/fc6fef42e5ef5886487bc64a2a962dff30393eba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index f60ff477b9e9..459c0021c67c 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -82,13 +82,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "ansel";
-  version = "0-unstable-2026-05-08";
+  version = "0-unstable-2026-05-26";
 
   src = fetchFromGitHub {
     owner = "aurelienpierreeng";
     repo = "ansel";
-    rev = "6612c07ad1fd9b6411ece87ba49e02b46880c576";
-    hash = "sha256-peAkfXrJPpjwUO1So9HklhqNw+gnVuliphVP3LWob1w=";
+    rev = "8b076d84f00ac9aec09bbbeebc3c8bf888faab06";
+    hash = "sha256-UApU+O6HbOkMt3gCIjpD4weFa/koD7ZkcsnhsfL6mD8=";
     fetchSubmodules = true;
   };
 
