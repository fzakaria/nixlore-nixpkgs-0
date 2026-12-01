From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smartgit: 26.1.059 -> 26.2.027
Date: Tue, 01 Dec 2026 08:26:13 +0000
Message-ID: <596009.patch.c3aeab23ab30@nixpkgs.nixlore.dev>
In-Reply-To: <596009@nixpkgs.nixlore.dev>
References: <596009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596009/commits/c3aeab23ab3033d144608b80b8885df7c33818dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smartgit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smartgit/package.nix b/pkgs/by-name/sm/smartgit/package.nix
index 7424cc584399..7abc49aa4916 100644
--- a/pkgs/by-name/sm/smartgit/package.nix
+++ b/pkgs/by-name/sm/smartgit/package.nix
@@ -18,13 +18,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "smartgit";
-  version = "26.1.059";
+  version = "26.2.027";
 
   src = fetchurl {
     url = "https://download.smartgit.dev/smartgit/smartgit-${
       builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
     }-no-git-linux-amd64.tar.gz";
-    hash = "sha256-eVBRogdS9BbSxIb8F97fws4R504PEQpObns5k15hui8=";
+    hash = "sha256-xabytmFLXAfJMcGnXLi7LLleyI7fR/5bpwbXjrbMFVQ=";
   };
 
   nativeBuildInputs = [
