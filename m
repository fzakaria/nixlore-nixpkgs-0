From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_cyclonedds-cxx:_0.10.5_=E2=86=92_11.0.1?=
Date: Fri, 17 Jul 2026 09:47:19 +0000
Message-ID: <542894.patch.a63cef94c66b@nixpkgs.nixlore.dev>
In-Reply-To: <542894@nixpkgs.nixlore.dev>
References: <542894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542894/commits/a63cef94c66b024f5948770f79188afb4bd76508
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyclonedds-cxx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cy/cyclonedds-cxx/package.nix b/pkgs/by-name/cy/cyclonedds-cxx/package.nix
index 702e2554f3e5..605fccd0a628 100644
--- a/pkgs/by-name/cy/cyclonedds-cxx/package.nix
+++ b/pkgs/by-name/cy/cyclonedds-cxx/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cyclonedds-cxx";
-  version = "0.10.5";
+  version = "11.0.1";
 
   outputs = [
     "out"
@@ -18,8 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "eclipse-cyclonedds";
     repo = "cyclonedds-cxx";
-    rev = finalAttrs.version;
-    hash = "sha256-whFVEQec/Ca+dr6R7z9mMrNg315z3oIWchVT+vQ36So=";
+    tag = finalAttrs.version;
+    hash = "sha256-O6jNvq8NcwLxL7zIDeNdh10XUJ9FjHb3HYfCCa38cyA=";
   };
 
   nativeBuildInputs = [ cmake ];
