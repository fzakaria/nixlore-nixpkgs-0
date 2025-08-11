From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] julia_111: 1.11.5 -> 1.11.6
Date: Mon, 11 Aug 2025 07:42:11 +0000
Message-ID: <432738.patch.a4da09237ca4@nixpkgs.nixlore.dev>
In-Reply-To: <432738@nixpkgs.nixlore.dev>
References: <432738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432738/commits/a4da09237ca441d09e4b76c3cfca6b55ad0489ec
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aa9abfd7203aa473e0979bc44fd580c1f9bbaf14)
---
 pkgs/development/compilers/julia/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 77311f5e76bc..1a37dd5df768 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -79,8 +79,8 @@ in
   );
   julia_111 = wrapJulia (
     callPackage (import ./generic.nix {
-      version = "1.11.5";
-      hash = "sha256-FHYm22toh7+2YSy2zSpI1omAZkn6403HSf3cg3XCxiU=";
+      version = "1.11.6";
+      hash = "sha256-smje9BrcF0lsPg59y14nssvmocYcePZGNUTF9Mc0Foo=";
       patches = [
         ./patches/1.11/0002-skip-failing-and-flaky-tests.patch
       ];
