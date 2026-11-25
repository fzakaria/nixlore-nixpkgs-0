From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protolint: 0.58.0 -> 0.59.1
Date: Wed, 25 Nov 2026 12:55:29 +0000
Message-ID: <593049.patch.dfdb80346036@nixpkgs.nixlore.dev>
In-Reply-To: <593049@nixpkgs.nixlore.dev>
References: <593049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593049/commits/dfdb80346036c5797e91170abc601f6b39d798ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protolint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/protolint/package.nix b/pkgs/by-name/pr/protolint/package.nix
index 9c78ae024a92..45a377e17a86 100644
--- a/pkgs/by-name/pr/protolint/package.nix
+++ b/pkgs/by-name/pr/protolint/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule rec {
   pname = "protolint";
-  version = "0.58.0";
+  version = "0.59.1";
 
   src = fetchFromGitHub {
     owner = "yoheimuta";
     repo = "protolint";
     rev = "v${version}";
-    hash = "sha256-4GqI9jDoNTLZCz6fZEm31jrhtehAKurj3ILyjKS9bjs=";
+    hash = "sha256-A32MJN1/JVb2Mf5bTtrOUTcwbCRWoeGMaWoeonV6lEg=";
   };
 
-  vendorHash = "sha256-uJwr2NXnAui+SZkpHdJxQkGK8uyTTcNdtzNx8BY717o=";
+  vendorHash = "sha256-UyVzBiA2zvv2AQSrjY3SE1G73hvUlIyQaHeQabE1sGo=";
 
   # Something about the way we run tests causes issues. It doesn't happen
   # when using "go test" directly:
