From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eloquent: 1.4 -> 1.5
Date: Tue, 01 Sep 2026 11:46:56 +0000
Message-ID: <558768.patch.f75afc376b2b@nixpkgs.nixlore.dev>
In-Reply-To: <558768@nixpkgs.nixlore.dev>
References: <558768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558768/commits/f75afc376b2b5900e0da069e0663d5180067aff4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/eloquent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/eloquent/package.nix b/pkgs/by-name/el/eloquent/package.nix
index 2979daf0c3aa..da6d4762473d 100644
--- a/pkgs/by-name/el/eloquent/package.nix
+++ b/pkgs/by-name/el/eloquent/package.nix
@@ -28,14 +28,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eloquent";
-  version = "1.4";
+  version = "1.5";
 
   src = fetchFromGitHub {
     owner = "sonnyp";
     repo = "Eloquent";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-wY/blD399GhEOdnQf/uVLHSmYUZTO1ZnL6+oOAhVqFA=";
+    hash = "sha256-lfZjbp6w6BDpQ2yB6/p7a78Dqtys/ZTljqYbJSozgto=";
   };
 
   nativeBuildInputs = [
