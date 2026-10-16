From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockpit-dockermanager: 1.0.8.2 -> 1.0.9.1
Date: Fri, 16 Oct 2026 01:01:04 +0000
Message-ID: <574660.patch.5f1af8c34c37@nixpkgs.nixlore.dev>
In-Reply-To: <574660@nixpkgs.nixlore.dev>
References: <574660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574660/commits/5f1af8c34c37814ca1cc1f0df2164db73beba17a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockpit-dockermanager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cockpit-dockermanager/package.nix b/pkgs/by-name/co/cockpit-dockermanager/package.nix
index 3e31a28c3b42..6edcef7ade4b 100644
--- a/pkgs/by-name/co/cockpit-dockermanager/package.nix
+++ b/pkgs/by-name/co/cockpit-dockermanager/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cockpit-dockermanager";
-  version = "1.0.8.2";
+  version = "1.0.9.1";
 
   src = fetchFromGitHub {
     owner = "chrisjbawden";
     repo = "cockpit-dockermanager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NYRLlS9mk1OOlpX3L8ezl6Cvn2kP9+8YDLzuCb54pso=";
+    hash = "sha256-guqyXG9X/bvtethpAQmsp8HTVAhnHAAP+sEriqaaGbc=";
   };
 
   __structuredAttrs = true;
