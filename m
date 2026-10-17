From: "xqtc" <tila@heroin.trade>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ziglint: 0.6.1 -> 0.6.2
Date: Sat, 17 Oct 2026 01:07:26 +0000
Message-ID: <575058.patch.8b3aed0f9720@nixpkgs.nixlore.dev>
In-Reply-To: <575058@nixpkgs.nixlore.dev>
References: <575058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575058/commits/8b3aed0f97200a5b4b2d388ea793e355ea058994
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5377e0e821b7163232e88c7f77741856df322ae5)
---
 pkgs/by-name/zi/ziglint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/ziglint/package.nix b/pkgs/by-name/zi/ziglint/package.nix
index 1d7f3d98032a..c6a93e12b913 100644
--- a/pkgs/by-name/zi/ziglint/package.nix
+++ b/pkgs/by-name/zi/ziglint/package.nix
@@ -11,13 +11,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ziglint";
-  version = "0.6.1";
+  version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "rockorager";
     repo = "ziglint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P1Ti5wVsznddZ2ZdkidRKAdKkPAUXSbsQp7DyFBa9Co=";
+    hash = "sha256-x6Ws83fg/9KAkTucgUpMI+PZ6BwkOCOHk9sFnyZZmrk=";
   };
 
   postPatch = ''
