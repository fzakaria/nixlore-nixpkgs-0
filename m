From: "matmorel" <matmorel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v3.4.38.2 -> v3.4.40.2
Date: Mon, 22 Dec 2025 23:37:58 +0000
Message-ID: <473444.patch.fa5b50106c2f@nixpkgs.nixlore.dev>
In-Reply-To: <473444@nixpkgs.nixlore.dev>
References: <473444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473444/commits/fa5b50106c2f0ed56d8b1f9634936752ebf0081c
X-GitHub-Login: matmorel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atlauncher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
index 2ec41ca791d2..7b0d5833b062 100644
--- a/pkgs/by-name/at/atlauncher/package.nix
+++ b/pkgs/by-name/at/atlauncher/package.nix
@@ -24,13 +24,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "atlauncher";
-  version = "3.4.38.2";
+  version = "3.4.40.2";
 
   src = fetchFromGitHub {
     owner = "ATLauncher";
     repo = "ATLauncher";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-x8ch8BdUckweuwEvsOxYG2M5UmbW4fRjF/jJ6feIjIA=";
+    hash = "sha256-sV6eWIgx/0e+uUCbbRwAPPqNcFWUQWyuHnzrwcYJkqA=";
   };
 
   postPatch = ''
