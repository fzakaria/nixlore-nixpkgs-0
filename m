From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scalingo: 1.52.0 -> 1.53.0
Date: Fri, 04 Dec 2026 19:19:27 +0000
Message-ID: <597615.patch.7ea02e87f42b@nixpkgs.nixlore.dev>
In-Reply-To: <597615@nixpkgs.nixlore.dev>
References: <597615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597615/commits/7ea02e87f42b649104c580dbd329354db2253ace
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalingo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scalingo/package.nix b/pkgs/by-name/sc/scalingo/package.nix
index 28111f9db840..be98b27aad3f 100644
--- a/pkgs/by-name/sc/scalingo/package.nix
+++ b/pkgs/by-name/sc/scalingo/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule rec {
   pname = "scalingo";
-  version = "1.52.0";
+  version = "1.53.0";
 
   src = fetchFromGitHub {
     owner = "scalingo";
     repo = "cli";
     rev = version;
-    hash = "sha256-1AMXMt7Bs5Nxm8ajwa3QSPHH+1BoOvPQurjlva/VA2A=";
+    hash = "sha256-MM2H7hUuYCdl0be1Bij5KemM+MvXnQSuOKxCMyD3LE8=";
   };
 
   vendorHash = null;
