From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libslirp: 4.9.7 -> 4.9.8
Date: Thu, 03 Dec 2026 20:07:34 +0000
Message-ID: <597191.patch.f1d5cb9ea457@nixpkgs.nixlore.dev>
In-Reply-To: <597191@nixpkgs.nixlore.dev>
References: <597191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597191/commits/f1d5cb9ea457493cce4d69d34945650d823a2228
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 42f7ab9f210c810d77a3081cb3936ff2e6a7f9ee)
---
 pkgs/by-name/li/libslirp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libslirp/package.nix b/pkgs/by-name/li/libslirp/package.nix
index 77d410f234b6..e5224e1a8d39 100644
--- a/pkgs/by-name/li/libslirp/package.nix
+++ b/pkgs/by-name/li/libslirp/package.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libslirp";
-  version = "4.9.7";
+  version = "4.9.8";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "slirp";
     repo = "libslirp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pgqZ2bToa6GvUhrql7b/+jxO20vvduFsSYciXztU9F4=";
+    hash = "sha256-NfJyZlPSj0F8RxGNp/yDRXgAiHG1M7PYMKYQ7dmL18I=";
   };
 
   __structuredAttrs = true;
