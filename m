From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kompose: 1.38.0 -> 1.39.0
Date: Wed, 25 Nov 2026 00:45:55 +0000
Message-ID: <592757.patch.6e11052e41c3@nixpkgs.nixlore.dev>
In-Reply-To: <592757@nixpkgs.nixlore.dev>
References: <592757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592757/commits/6e11052e41c380747187d0fb7305a4faa06ee627
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kompose/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/kompose/package.nix b/pkgs/by-name/ko/kompose/package.nix
index 219033439940..487a237cf8a0 100644
--- a/pkgs/by-name/ko/kompose/package.nix
+++ b/pkgs/by-name/ko/kompose/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kompose";
-  version = "1.38.0";
+  version = "1.39.0";
 
   src = fetchFromGitHub {
     owner = "kubernetes";
     repo = "kompose";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-d2rUkLGU9s2+LTBI3N7WZx1ByDv05DOUq/2OCQViiOM=";
+    hash = "sha256-gpgHs8LQv4tuuCbw4vyL9kW9w9m/+oAAI7to3q6coRI=";
   };
 
-  vendorHash = "sha256-53G3nkz+uTwpgiZZFfmrv7Wv6d8iVm6xVyRuxjKA5Po=";
+  vendorHash = "sha256-ONbHHO0+g5bEYhmCuVsS17+zTEEbbekPSVWpp9tNjDw=";
 
   nativeBuildInputs = [
     installShellFiles
