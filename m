From: "algorithmiker" <104317939+algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tango-cpp: 10.1.2 -> 10.3.0
Date: Tue, 07 Apr 2026 14:57:30 +0000
Message-ID: <507632.patch.02648ba9d9cf@nixpkgs.nixlore.dev>
In-Reply-To: <507632@nixpkgs.nixlore.dev>
References: <507632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507632/commits/02648ba9d9cf0191ed9f71a1b3c57c08f4164d4a
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tango-cpp/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ta/tango-cpp/package.nix b/pkgs/by-name/ta/tango-cpp/package.nix
index 1a5ca1ce21d8..3b6ff008a33a 100644
--- a/pkgs/by-name/ta/tango-cpp/package.nix
+++ b/pkgs/by-name/ta/tango-cpp/package.nix
@@ -16,24 +16,16 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "tango-cpp";
-  version = "10.1.2";
+  version = "10.3.0";
 
   src = fetchFromGitLab {
     owner = "tango-controls";
     repo = "cppTango";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-8AFQMw3mUKbHFJBm3Xmme2ehqgZowLQsU0cn1gMLbTc=";
+    hash = "sha256-X4r2nMdW61TAqDLcVZ0tibJnn/ffXHt8RWSBDRqA0/8=";
   };
 
-  patches = [
-    # corresponds to PR https://gitlab.com/tango-controls/cppTango/-/merge_requests/1525
-    (fetchpatch {
-      url = "https://gitlab.com/tango-controls/cppTango/-/commit/66bd2d9deb79fb557eb2314376f9559e7476d3a1.patch";
-      hash = "sha256-ZUcBS4apVfXmXKnpGOQJ9DF8t79qJ2yqKXwaseiOC6U=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     cppzmq
