From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-doctor: 8.4.4 -> 8.4.5
Date: Wed, 25 Nov 2026 08:38:27 +0000
Message-ID: <592932.patch.08ca82fbab8e@nixpkgs.nixlore.dev>
In-Reply-To: <592932@nixpkgs.nixlore.dev>
References: <592932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592932/commits/08ca82fbab8e443bf10d4329809e7640c980b813
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/thegeeklab/ansible-doctor/compare/v8.4.4...v8.4.5

Changelog: https://github.com/thegeeklab/ansible-doctor/releases/tag/v8.4.5
---
 pkgs/by-name/an/ansible-doctor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/ansible-doctor/package.nix b/pkgs/by-name/an/ansible-doctor/package.nix
index 395893452fe9..f178056785a5 100644
--- a/pkgs/by-name/an/ansible-doctor/package.nix
+++ b/pkgs/by-name/an/ansible-doctor/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ansible-doctor";
-  version = "8.4.4";
+  version = "8.4.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "thegeeklab";
     repo = "ansible-doctor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iM53oerzV7F+pSGSITpkm5fD/YcyBA2p8ekZVgZLrto=";
+    hash = "sha256-Z7dqBVPe/+zPCCudWXcp7+lPDy/Q+51u/f/jtBcZea4=";
   };
 
   build-system = with python3Packages; [
