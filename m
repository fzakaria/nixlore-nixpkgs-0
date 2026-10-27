From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tweeny: 4.1.0 -> 4.2.0
Date: Tue, 27 Oct 2026 09:18:54 +0000
Message-ID: <579596.patch.2d1784e87fa2@nixpkgs.nixlore.dev>
In-Reply-To: <579596@nixpkgs.nixlore.dev>
References: <579596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579596/commits/2d1784e87fa249cdfc6a5bb96638f96e7503de77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/tweeny/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tw/tweeny/package.nix b/pkgs/by-name/tw/tweeny/package.nix
index 22dea1089a2e..6159cb4c51a4 100644
--- a/pkgs/by-name/tw/tweeny/package.nix
+++ b/pkgs/by-name/tw/tweeny/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tweeny";
-  version = "4.1.0";
+  version = "4.2.0";
 
   src = fetchFromGitHub {
     owner = "mobius3";
     repo = "tweeny";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-foFS9ilPjseU4FAG6paPNkC5TY271f8QVgpcscbdUrs=";
+    sha256 = "sha256-eQa5jdWBhOzGOmkVTu4ULHxfKeXPKVy/cptVhqZToYo=";
   };
 
   nativeBuildInputs = [
