From: "Nikhil Singh" <nik.singh710@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf-preview: 0-unstable-2025-06-26 -> 0-unstable-2026-02-22
Date: Mon, 23 Feb 2026 07:30:50 +0000
Message-ID: <493232.patch.c729380e28d0@nixpkgs.nixlore.dev>
In-Reply-To: <493232@nixpkgs.nixlore.dev>
References: <493232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493232/commits/c729380e28d0a4eb10669b436aab5e7889c139ef
X-GitHub-Login: semi710
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fz/fzf-preview/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fz/fzf-preview/package.nix b/pkgs/by-name/fz/fzf-preview/package.nix
index c636114ff510..a055104b3779 100644
--- a/pkgs/by-name/fz/fzf-preview/package.nix
+++ b/pkgs/by-name/fz/fzf-preview/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation {
   pname = "fzf-preview";
-  version = "0-unstable-2025-06-26";
+  version = "0-unstable-2026-02-22";
 
   src = fetchFromGitHub {
     owner = "niksingh710";
     repo = "fzf-preview";
-    rev = "5f6e936d1c3943192f9bdade71cff8879bdab3a6";
-    hash = "sha256-vDgYv9PjQQYcMKG97ryncd30JPplnEqAKBp5hAE0E+o=";
+    rev = "5e5a5a5c4258fa86300cb56224e31416ff7401b5";
+    hash = "sha256-ZjBoTsZ2ymfhmUbMpMWT1MB20kLf0BILnCDu75F6WEQ=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
