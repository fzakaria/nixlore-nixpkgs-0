From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] still: 0.0.9 -> 0.0.10
Date: Wed, 19 Aug 2026 23:14:07 +0000
Message-ID: <554511.patch.868d98f599d4@nixpkgs.nixlore.dev>
In-Reply-To: <554511@nixpkgs.nixlore.dev>
References: <554511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554511/commits/868d98f599d478a47b39abba13b1ba2d4705984e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/still/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/still/package.nix b/pkgs/by-name/st/still/package.nix
index f0459249b1d0..0539fd2a6eea 100644
--- a/pkgs/by-name/st/still/package.nix
+++ b/pkgs/by-name/st/still/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "still";
-  version = "0.0.9";
+  version = "0.0.10";
 
   src = fetchFromGitHub {
     owner = "faergeek";
     repo = "still";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bZo4SvBB5pSdvwxuE3+A2iz1um1kSZQ62chR0lOjpj8=";
+    hash = "sha256-4ysI2U4k93ccC8gRoA+AcgTamSIL1ficLfqS8bc8vlY=";
   };
 
   nativeBuildInputs = [
