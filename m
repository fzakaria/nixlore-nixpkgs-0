From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 22.0.0-unstable-2025-12-21 -> 22.0.0-unstable-2025-12-28
Date: Mon, 29 Dec 2025 04:12:14 +0000
Message-ID: <474960.patch.75cf7d1764fe@nixpkgs.nixlore.dev>
In-Reply-To: <474960@nixpkgs.nixlore.dev>
References: <474960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474960/commits/75cf7d1764fe59788325e68cbc862bbb1943b841
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 90f237dbc1db..2493597be825 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -27,9 +27,9 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.2".officialRelease.sha256 = "sha256-SgZdBL0ivfv6/4EqmPQ+I57qT2t6i/rqnm20+T1BsFY=";
     "22.0.0-git".gitRelease = {
-      rev = "185f5fd5ce4c65116ca8cf6df467a682ef090499";
-      rev-version = "22.0.0-unstable-2025-12-21";
-      sha256 = "sha256-NcDH3JspWmq6B3wFy4wkbAzdpsKJojrJpQyAIm7qFdQ=";
+      rev = "2c72af88213c0f9c507d9c8b34a39de8173a6fcc";
+      rev-version = "22.0.0-unstable-2025-12-28";
+      sha256 = "sha256-R7WcZLas5+a4gUDzG0EBLL1S56PvUBZM6c91nYhmEsQ=";
     };
   }
   // llvmVersions;
