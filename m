From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soapyaudio: 0.1.2 -> 0.2.0
Date: Tue, 17 Nov 2026 13:33:17 +0000
Message-ID: <589514.patch.a5d55e30b40d@nixpkgs.nixlore.dev>
In-Reply-To: <589514@nixpkgs.nixlore.dev>
References: <589514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589514/commits/a5d55e30b40d263e34dd7b59369fd010e54b419b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapyaudio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/soapyaudio/package.nix b/pkgs/by-name/so/soapyaudio/package.nix
index 1ed63407c06c..fe747401aff9 100644
--- a/pkgs/by-name/so/soapyaudio/package.nix
+++ b/pkgs/by-name/so/soapyaudio/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "soapyaudio";
-  version = "0.1.2";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "pothosware";
     repo = "SoapyAudio";
     tag = "soapy-audio-${finalAttrs.version}";
-    hash = "sha256-0o1HxqzYhZY2qbG/YG7VbWvXqDHBs0hkpw/xRDm5AdM=";
+    hash = "sha256-zpEniDwjHFA/pk2hv4iuFpo5ae8JhXD5qcGGL9RDR2s=";
   };
 
   strictDeps = true;
