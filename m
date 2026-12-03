From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libslirp: 4.9.7 -> 4.9.8
Date: Thu, 03 Dec 2026 20:07:26 +0000
Message-ID: <597190.patch.50d030872465@nixpkgs.nixlore.dev>
In-Reply-To: <597190@nixpkgs.nixlore.dev>
References: <597190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597190/commits/50d03087246542e9d627060545ae48793b9df029
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 42f7ab9f210c810d77a3081cb3936ff2e6a7f9ee)
---
 pkgs/by-name/li/libslirp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libslirp/package.nix b/pkgs/by-name/li/libslirp/package.nix
index a8a73d8b2168..e528321e3a8f 100644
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
 
   separateDebugInfo = true;
