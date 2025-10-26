From: "marcel" <47798787+Supermarcel10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] - Bump Grayjay 10 -> 12
Date: Sun, 26 Oct 2025 18:27:23 +0000
Message-ID: <455964.patch.379f168b784e@nixpkgs.nixlore.dev>
In-Reply-To: <455964@nixpkgs.nixlore.dev>
References: <455964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455964/commits/379f168b784e71476d1e6ee5d1b2d14bf8f60bc5
X-GitHub-Login: Supermarcel10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grayjay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index 3b2269ed1eef..5d2c8ab94c3d 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -35,13 +35,13 @@
   _experimental-update-script-combinators,
 }:
 let
-  version = "10";
+  version = "12";
   src = fetchFromGitLab {
     domain = "gitlab.futo.org";
     owner = "videostreaming";
     repo = "Grayjay.Desktop";
     tag = version;
-    hash = "sha256-ap0NnjyBjvyFjHPu9vACQMoOXqwz90/8QqSfPFqfh5U=";
+    hash = "sha256-+Rm7dHXsna0espYe3hti2X3YO6E4aWcMY3VXljNqoXU=";
     fetchSubmodules = true;
     fetchLFS = true;
   };
@@ -52,7 +52,7 @@ let
     sourceRoot = "source/Grayjay.Desktop.Web";
 
     npmBuildScript = "build";
-    npmDepsHash = "sha256-3RMUV6o6422PEuqYg7B+y6JjlaiHDhnwsgsaKEbu5BM=";
+    npmDepsHash = "sha256-3nPzQcDWhPCdLrPvwGY+K0t1OSxWrVwQ3hH7i0eynRU=";
 
     installPhase = ''
       runHook preInstall
