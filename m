From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libyang: 3.13.6 -> 6.4.13
Date: Fri, 27 Nov 2026 21:41:22 +0000
Message-ID: <594349.patch.56c4adbc8214@nixpkgs.nixlore.dev>
In-Reply-To: <594349@nixpkgs.nixlore.dev>
References: <594349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594349/commits/56c4adbc82149784150d8ad5753e1fc7fbffc1c3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/CESNET/libyang/compare/v3.13.6...v6.4.13
https://github.com/CESNET/libyang/releases/tag/v6.4.13
https://github.com/CESNET/libyang/releases/tag/v5.8.6
https://github.com/CESNET/libyang/releases/tag/v5.4.9
https://github.com/CESNET/libyang/releases/tag/v4.2.2

Fixes CVE-2026-41401.

(cherry picked from commit 71f0b838dd78e9199b0f82002cb43188ac1cf11e)
---
 pkgs/by-name/li/libyang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libyang/package.nix b/pkgs/by-name/li/libyang/package.nix
index 85ef0f7499e1..63bc57a56875 100644
--- a/pkgs/by-name/li/libyang/package.nix
+++ b/pkgs/by-name/li/libyang/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libyang";
-  version = "3.13.6";
+  version = "6.4.13";
 
   src = fetchFromGitHub {
     owner = "CESNET";
     repo = "libyang";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-rc/WdBCVZDwensqnVMrQXCPevLg0INidzN9Qwhqw2Mk=";
+    hash = "sha256-kykfPU7tGkPY2nYKGDDiOwKpheNvsnDST9bX7nCpKzM=";
   };
 
   outputs = [
