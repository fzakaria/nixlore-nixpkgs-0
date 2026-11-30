From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] got: 0.129 -> 0.131
Date: Mon, 30 Nov 2026 11:46:05 +0000
Message-ID: <595527.patch.ac59b97580a6@nixpkgs.nixlore.dev>
In-Reply-To: <595527@nixpkgs.nixlore.dev>
References: <595527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595527/commits/ac59b97580a6792a74fe8b53d98e99db4b333b1d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3d11aa1d111d585782fbd87b4863bf7ad463759e)
---
 pkgs/by-name/go/got/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/got/package.nix b/pkgs/by-name/go/got/package.nix
index f7e1efafc506..fafb4f0c7a4a 100644
--- a/pkgs/by-name/go/got/package.nix
+++ b/pkgs/by-name/go/got/package.nix
@@ -25,11 +25,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "got";
-  version = "0.129";
+  version = "0.131";
 
   src = fetchurl {
     url = "https://gameoftrees.org/releases/portable/got-portable-${finalAttrs.version}.tar.gz";
-    hash = "sha256-Qg8um+iLXn3jOyR/auIbkYwRPM6yy5qUs3pG1RTzCj4=";
+    hash = "sha256-fAzeQgH+qjmNHpv4qLtpe7ObLfugWjF9n64g8bGbUfE=";
   };
 
   nativeBuildInputs = [
