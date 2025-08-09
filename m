From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vala-lint: 0-unstable-2024-08-28 -> 0-unstable-2025-08-03
Date: Sat, 09 Aug 2025 15:52:02 +0000
Message-ID: <432291.patch.20019fa747a2@nixpkgs.nixlore.dev>
In-Reply-To: <432291@nixpkgs.nixlore.dev>
References: <432291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432291/commits/20019fa747a264ce878a75b94391ce8eda74b61f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vala-lang/vala-lint/compare/4ed1443c35a8a84445fb59292d539358365d8263...a1d1a7bc0f740920e592fd788a836c402fd9825c
---
 pkgs/by-name/va/vala-lint/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/va/vala-lint/package.nix b/pkgs/by-name/va/vala-lint/package.nix
index 38fe25d0611f..4a7e0450194c 100644
--- a/pkgs/by-name/va/vala-lint/package.nix
+++ b/pkgs/by-name/va/vala-lint/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation {
   pname = "vala-lint";
-  version = "0-unstable-2024-08-28";
+  version = "0-unstable-2025-08-03";
 
   src = fetchFromGitHub {
     owner = "vala-lang";
     repo = "vala-lint";
-    rev = "4ed1443c35a8a84445fb59292d539358365d8263";
-    sha256 = "sha256-NPadBrL2g5w95slwDpp7kNXBgLJ9na8Yd/J7zm28SSo=";
+    rev = "a1d1a7bc0f740920e592fd788a836c402fd9825c";
+    sha256 = "sha256-63T+wLdnGtVBxKkkkj7gJx0ebApam922Z+cmk2R7Ys0=";
   };
 
   nativeBuildInputs = [
@@ -39,12 +39,6 @@ stdenv.mkDerivation {
     json-glib
   ];
 
-  postPatch = ''
-    # https://github.com/vala-lang/vala-lint/issues/181
-    substituteInPlace test/meson.build \
-      --replace "test('auto-fix', auto_fix_test, env: test_envars)" ""
-  '';
-
   doCheck = true;
 
   passthru = {
