From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silverfort-client: 3.7.6 -> 3.8.0
Date: Thu, 28 May 2026 11:10:18 +0000
Message-ID: <525174.patch.3a3acc5fe2f6@nixpkgs.nixlore.dev>
In-Reply-To: <525174@nixpkgs.nixlore.dev>
References: <525174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525174/commits/3a3acc5fe2f6595b8b070b998754548edaed59cc
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/si/silverfort-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/silverfort-client/package.nix b/pkgs/by-name/si/silverfort-client/package.nix
index f1ef20c29db6..dc1ab977ae36 100644
--- a/pkgs/by-name/si/silverfort-client/package.nix
+++ b/pkgs/by-name/si/silverfort-client/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "silverfort-client";
-  version = "3.7.6";
+  version = "3.8.0";
 
   src = requireFile rec {
     name = "${finalAttrs.pname}_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-r/za9JNQoVVowYp3DQ7nHfS+W74v5SZWOmRmIiRvOKw=";
+    hash = "sha256-L2AZ3XXAE91cfRg3tnPhiQfv3TiuI19dD+kuDPlClSc=";
     message = ''
       Due to the commercial license of Silverfort, Nix is unable to download
       Silverfort automatically. Please download ${name} manually and add it
