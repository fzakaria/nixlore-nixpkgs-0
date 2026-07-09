From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] last: 1651 -> 1654
Date: Thu, 09 Jul 2026 01:13:07 +0000
Message-ID: <539775.patch.7f89a9dc4ca3@nixpkgs.nixlore.dev>
In-Reply-To: <539775@nixpkgs.nixlore.dev>
References: <539775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539775/commits/7f89a9dc4ca38adaa93434fc27d3a4f170df4bfb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/last/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/last/package.nix b/pkgs/by-name/la/last/package.nix
index 82f6dc73ac7e..ffcd0b285b8d 100644
--- a/pkgs/by-name/la/last/package.nix
+++ b/pkgs/by-name/la/last/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "last";
-  version = "1651";
+  version = "1654";
 
   src = fetchFromGitLab {
     owner = "mcfrith";
     repo = "last";
     tag = finalAttrs.version;
-    hash = "sha256-TAc9prYydX5XO31f6p5DD7XMxVbNOW9ROtB7Agd7t8c=";
+    hash = "sha256-IN9rNrlt3ARmV1WnS4abF9PNRcWkRnREo2HYAAO/IKk=";
   };
 
   nativeBuildInputs = [
