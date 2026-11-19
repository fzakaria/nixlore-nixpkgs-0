From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fmit: 1.4.6 -> 1.4.7
Date: Thu, 19 Nov 2026 22:48:31 +0000
Message-ID: <590644.patch.ac436128c361@nixpkgs.nixlore.dev>
In-Reply-To: <590644@nixpkgs.nixlore.dev>
References: <590644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590644/commits/ac436128c3611374f7997b58c7ab38eda7c30e1b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fm/fmit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fm/fmit/package.nix b/pkgs/by-name/fm/fmit/package.nix
index 3f7c10cbe4a8..0449ff5c0059 100644
--- a/pkgs/by-name/fm/fmit/package.nix
+++ b/pkgs/by-name/fm/fmit/package.nix
@@ -19,13 +19,13 @@ assert portaudioSupport -> portaudio != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fmit";
-  version = "1.4.6";
+  version = "1.4.7";
 
   src = fetchFromGitHub {
     owner = "gillesdegottex";
     repo = "fmit";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-ydX5Yic0GZkOYyC4EHhf4XPPsdZJDEACssHkLlZrgkY=";
+    sha256 = "sha256-Om+VwU7nK8QyB4s61oMNODOorSHpoH8UEMoOdh2dwXM=";
   };
 
   nativeBuildInputs = [
