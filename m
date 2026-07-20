From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fmit: 1.3.3 -> 1.4.6
Date: Mon, 20 Jul 2026 14:54:35 +0000
Message-ID: <543874.patch.4a822b35265d@nixpkgs.nixlore.dev>
In-Reply-To: <543874@nixpkgs.nixlore.dev>
References: <543874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543874/commits/4a822b35265d71172165371db4990ef0601842d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fm/fmit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fm/fmit/package.nix b/pkgs/by-name/fm/fmit/package.nix
index 5889b19bfd53..3f7c10cbe4a8 100644
--- a/pkgs/by-name/fm/fmit/package.nix
+++ b/pkgs/by-name/fm/fmit/package.nix
@@ -19,13 +19,13 @@ assert portaudioSupport -> portaudio != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fmit";
-  version = "1.3.3";
+  version = "1.4.6";
 
   src = fetchFromGitHub {
     owner = "gillesdegottex";
     repo = "fmit";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-fi5/JCgum+TYexUuTRZNFWPPsR87P73gfYhozQYx3Rw=";
+    sha256 = "sha256-ydX5Yic0GZkOYyC4EHhf4XPPsdZJDEACssHkLlZrgkY=";
   };
 
   nativeBuildInputs = [
