From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmamba: 2.9.0 -> 2.10.0
Date: Tue, 27 Oct 2026 20:50:32 +0000
Message-ID: <579788.patch.0081a48e7d89@nixpkgs.nixlore.dev>
In-Reply-To: <579788@nixpkgs.nixlore.dev>
References: <579788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579788/commits/0081a48e7d890b665828aa6df93a0ec80d2847be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmamba/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmamba/package.nix b/pkgs/by-name/li/libmamba/package.nix
index 8e7120797fba..f72685ebb4b1 100644
--- a/pkgs/by-name/li/libmamba/package.nix
+++ b/pkgs/by-name/li/libmamba/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmamba";
-  version = "2.9.0";
+  version = "2.10.0";
 
   src = fetchFromGitHub {
     owner = "mamba-org";
     repo = "mamba";
     tag = finalAttrs.version;
-    hash = "sha256-Eh+EUI9TmnVjxgGp4yZhwzqa4WPr+fJzddIEqmAegIM=";
+    hash = "sha256-y6g7o8jOkXahPe9UZegHIUsaeEuriEnYbjnKYyyCX6Q=";
   };
 
   nativeBuildInputs = [
