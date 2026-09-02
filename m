From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quill-log: 12.2.0 -> 13.0.0
Date: Wed, 02 Sep 2026 08:26:27 +0000
Message-ID: <559041.patch.2774ba197cbe@nixpkgs.nixlore.dev>
In-Reply-To: <559041@nixpkgs.nixlore.dev>
References: <559041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559041/commits/2774ba197cbe69859375975cdc267af479827e1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quill-log/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quill-log/package.nix b/pkgs/by-name/qu/quill-log/package.nix
index 990329b8b7f2..4e141975f705 100644
--- a/pkgs/by-name/qu/quill-log/package.nix
+++ b/pkgs/by-name/qu/quill-log/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quill-log";
-  version = "12.2.0";
+  version = "13.0.0";
 
   src = fetchFromGitHub {
     owner = "odygrd";
     repo = "quill";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4UewMz4IKTlX8m0DvqTKV9YYfqgs2w2JaUdiEw/djEQ=";
+    hash = "sha256-O+BZHJk5bJOr3AS2pFXaCmssbywtSZfkVOcBJv2bOE8=";
   };
 
   nativeBuildInputs = [ cmake ];
