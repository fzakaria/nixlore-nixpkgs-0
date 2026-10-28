From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] got: 0.129 -> 0.131
Date: Wed, 28 Oct 2026 03:34:10 +0000
Message-ID: <579913.patch.3d11aa1d111d@nixpkgs.nixlore.dev>
In-Reply-To: <579913@nixpkgs.nixlore.dev>
References: <579913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579913/commits/3d11aa1d111d585782fbd87b4863bf7ad463759e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
