From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthingtray-minimal: 2.1.2 -> 2.1.6
Date: Tue, 03 Feb 2026 21:37:37 +0000
Message-ID: <486692.patch.27d9f747ae8a@nixpkgs.nixlore.dev>
In-Reply-To: <486692@nixpkgs.nixlore.dev>
References: <486692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486692/commits/27d9f747ae8a08d5ce9f6312a360cd4577a1578c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncthingtray/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/syncthingtray/package.nix b/pkgs/by-name/sy/syncthingtray/package.nix
index 43b82684ef26..3d9eac728616 100644
--- a/pkgs/by-name/sy/syncthingtray/package.nix
+++ b/pkgs/by-name/sy/syncthingtray/package.nix
@@ -27,14 +27,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.1.2";
+  version = "2.1.6";
   pname = "syncthingtray";
 
   src = fetchFromGitHub {
     owner = "Martchus";
     repo = "syncthingtray";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-VU47ncrgY00LJTrM4GKMDbhtFtBrcTwakhNCbcucoFo=";
+    hash = "sha256-UofXOFjlLyeGQa+4iXRedcThndJ8GfzPz44OhABYxAk=";
   };
 
   buildInputs = [
