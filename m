From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] got: 0.131 -> 0.130
Date: Tue, 01 Dec 2026 10:06:54 +0000
Message-ID: <596040.patch.a33b7d2971a0@nixpkgs.nixlore.dev>
In-Reply-To: <596040@nixpkgs.nixlore.dev>
References: <596040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596040/commits/a33b7d2971a0b9e4d8e91c5c26e61c4a1c3f7e12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/got/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/got/package.nix b/pkgs/by-name/go/got/package.nix
index fafb4f0c7a4a..f4085ac52bcb 100644
--- a/pkgs/by-name/go/got/package.nix
+++ b/pkgs/by-name/go/got/package.nix
@@ -25,11 +25,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "got";
-  version = "0.131";
+  version = "0.130";
 
   src = fetchurl {
     url = "https://gameoftrees.org/releases/portable/got-portable-${finalAttrs.version}.tar.gz";
-    hash = "sha256-fAzeQgH+qjmNHpv4qLtpe7ObLfugWjF9n64g8bGbUfE=";
+    hash = "sha256-k4MH3q09L0wR5CTploIc6pdt1t5JSBVyFEdQGUS9JRw=";
   };
 
   nativeBuildInputs = [
