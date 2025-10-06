From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] homebox: unpin go version
Date: Mon, 06 Oct 2025 14:06:42 +0000
Message-ID: <449147.patch.2168a84d553f@nixpkgs.nixlore.dev>
In-Reply-To: <449147@nixpkgs.nixlore.dev>
References: <449147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449147/commits/2168a84d553f1d58099ec0ee220eedadd11f78c7
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/ho/homebox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/homebox/package.nix b/pkgs/by-name/ho/homebox/package.nix
index 67a208edbb94..e3d582977e00 100644
--- a/pkgs/by-name/ho/homebox/package.nix
+++ b/pkgs/by-name/ho/homebox/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pnpm_9,
   nodejs,
-  go_1_24,
+  go,
   git,
   cacert,
   nixosTests,
@@ -28,7 +28,7 @@ buildGoModule {
   # Since we do pnpm thing in those it fails if we don't explicitly remove them
   overrideModAttrs = _: {
     nativeBuildInputs = [
-      go_1_24
+      go
       git
       cacert
     ];
