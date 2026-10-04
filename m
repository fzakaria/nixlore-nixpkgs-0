From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] myanon: 0.8.5 -> 0.8.8
Date: Sun, 04 Oct 2026 06:04:29 +0000
Message-ID: <570074.patch.988945b86910@nixpkgs.nixlore.dev>
In-Reply-To: <570074@nixpkgs.nixlore.dev>
References: <570074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570074/commits/988945b86910752d956bdcac229c4a6c6154967e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/myanon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/my/myanon/package.nix b/pkgs/by-name/my/myanon/package.nix
index 040de9e643a8..4578c6f58973 100644
--- a/pkgs/by-name/my/myanon/package.nix
+++ b/pkgs/by-name/my/myanon/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "myanon";
-  version = "0.8.5";
+  version = "0.8.8";
 
   src = fetchFromGitHub {
     owner = "ppomes";
     repo = "myanon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H3XmYenPCxWD3EpxF33oEKYR5Q9mwwDhFgA7vLraIio=";
+    hash = "sha256-HKnoEUxofoTJBAf6nrljYafrvc1cmDx0RqQK87D1vY0=";
   };
 
   nativeBuildInputs = [
