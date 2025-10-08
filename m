From: "dawnofmidnight" <dawnofmidnight@duck.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_grpc-tools:_1.12.4_=E2=86=92_1.13.0?=
Date: Wed, 08 Oct 2025 14:33:24 +0000
Message-ID: <449946.patch.7a49b218a4a5@nixpkgs.nixlore.dev>
In-Reply-To: <449946@nixpkgs.nixlore.dev>
References: <449946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449946/commits/7a49b218a4a56999171bef02aae8b803bbfa8ed3
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grpc-tools/package.nix b/pkgs/by-name/gr/grpc-tools/package.nix
index 220d236dffe2..ba5ff88c3d51 100644
--- a/pkgs/by-name/gr/grpc-tools/package.nix
+++ b/pkgs/by-name/gr/grpc-tools/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "grpc-tools";
-  version = "1.12.4";
+  version = "1.13.0";
 
   src = fetchFromGitHub {
     owner = "grpc";
     repo = "grpc-node";
-    tag = "grpc-tools@${version}";
-    hash = "sha256-708lBIGW5+vvSTrZHl/kc+ck7JKNXElrghIGDrMSyx8=";
+    tag = "grpc-tool@${version}";
+    hash = "sha256-bLG7hIKr0maFu/at4Vmf59YMwGAnAEOdPbRlGLasm2k=";
     fetchSubmodules = true;
   };
 
