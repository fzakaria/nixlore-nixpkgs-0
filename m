From: "Toomoch" <vallsfustearnau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kanshi: 1.8.0 -> 1.9.0
Date: Sat, 07 Mar 2026 12:18:31 +0000
Message-ID: <497540.patch.381e534e23d3@nixpkgs.nixlore.dev>
In-Reply-To: <497540@nixpkgs.nixlore.dev>
References: <497540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497540/commits/381e534e23d384f2b9c2cd7d1bd11d7be4136cea
X-GitHub-Login: macaquinyho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanshi/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ka/kanshi/package.nix b/pkgs/by-name/ka/kanshi/package.nix
index f0aca5ea07ef..e1cd6fd68672 100644
--- a/pkgs/by-name/ka/kanshi/package.nix
+++ b/pkgs/by-name/ka/kanshi/package.nix
@@ -8,20 +8,21 @@
   scdoc,
   wayland,
   wayland-scanner,
-  libvarlink,
+  vali,
   libscfg,
+  cmake,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kanshi";
-  version = "1.8.0";
+  version = "1.9.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "emersion";
     repo = "kanshi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-90FnVtiYR8AEAddIQe9sfgQDMO8OqlQ8fNy/nJsbhKs=";
+    hash = "sha256-F6wyNFygU3uPBliDPOp5EdTeCx/5ZulnC9MOqYtiVQw=";
   };
 
   strictDeps = true;
@@ -40,8 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     wayland
-    libvarlink
     libscfg
+    vali
   ];
 
   meta = {
