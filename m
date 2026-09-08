From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblognorm: 2.1.0 -> 2.1.1
Date: Tue, 08 Sep 2026 14:12:47 +0000
Message-ID: <561279.patch.b1a2b7c8aabe@nixpkgs.nixlore.dev>
In-Reply-To: <561279@nixpkgs.nixlore.dev>
References: <561279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561279/commits/b1a2b7c8aabe69dc4d196ae0649094640f9339a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblognorm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liblognorm/package.nix b/pkgs/by-name/li/liblognorm/package.nix
index 5211eaf7e93c..64ace50ff842 100644
--- a/pkgs/by-name/li/liblognorm/package.nix
+++ b/pkgs/by-name/li/liblognorm/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "liblognorm";
-  version = "2.1.0";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "rsyslog";
     repo = "liblognorm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XHfTSLYjfGRNmPUQrLWK+Co4v4cCmtfhZ0wruAC0RNI=";
+    hash = "sha256-pkOXAyzYBAfFbT2Pmr/AK3gNF7K2/z9ue6PKdJGI3ts=";
   };
 
   postPatch = ''
