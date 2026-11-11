From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zimfw: 1.20.2 -> 1.21.1
Date: Wed, 11 Nov 2026 08:22:52 +0000
Message-ID: <586607.patch.ed0d1c179f61@nixpkgs.nixlore.dev>
In-Reply-To: <586607@nixpkgs.nixlore.dev>
References: <586607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586607/commits/ed0d1c179f61343422c4475a54d8d5413cf99124
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zimfw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/zimfw/package.nix b/pkgs/by-name/zi/zimfw/package.nix
index 74c92885b079..4ef6ddfd9dd9 100644
--- a/pkgs/by-name/zi/zimfw/package.nix
+++ b/pkgs/by-name/zi/zimfw/package.nix
@@ -6,14 +6,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zimfw";
-  version = "1.20.2";
+  version = "1.21.1";
   src = fetchFromGitHub {
     owner = "zimfw";
     repo = "zimfw";
     tag = "v${finalAttrs.version}";
     ## zim only needs this one file to be installed.
     sparseCheckout = [ "zimfw.zsh" ];
-    hash = "sha256-JY2NIyhKMslnuvnMrYKuD53qpyqWSThB7lQ6SsHhvp0=";
+    hash = "sha256-RxjiSo/wwExBwV+WwlabJU5biEHHj30RCDmESQ0/5Kk=";
   };
   strictDeps = true;
   dontConfigure = true;
