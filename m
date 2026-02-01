From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nn: set pname
Date: Sun, 01 Feb 2026 22:12:52 +0000
Message-ID: <486059.patch.3517d8283ea8@nixpkgs.nixlore.dev>
In-Reply-To: <486059@nixpkgs.nixlore.dev>
References: <486059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486059/commits/3517d8283ea828317114705c7fad50e9b8ba3c12
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nn/nn/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nn/nn/package.nix b/pkgs/by-name/nn/nn/package.nix
index 43d97cd59106..792890e5c422 100644
--- a/pkgs/by-name/nn/nn/package.nix
+++ b/pkgs/by-name/nn/nn/package.nix
@@ -5,7 +5,7 @@
   unstableGitUpdater,
 }:
 stdenv.mkDerivation (finalAttrs: {
-  name = "nn";
+  pname = "nn";
   version = "2.0.8-unstable-2024-04-08";
 
   src = fetchFromGitHub {
