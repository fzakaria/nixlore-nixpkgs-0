From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libredwg: 0.14 -> 0.15
Date: Sat, 28 Nov 2026 18:13:04 +0000
Message-ID: <594664.patch.3fda084f8c8a@nixpkgs.nixlore.dev>
In-Reply-To: <594664@nixpkgs.nixlore.dev>
References: <594664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594664/commits/3fda084f8c8a1bf186d9cace7da66d43b327bd86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libredwg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libredwg/package.nix b/pkgs/by-name/li/libredwg/package.nix
index 7be73fc5756f..ce5028c78bcb 100644
--- a/pkgs/by-name/li/libredwg/package.nix
+++ b/pkgs/by-name/li/libredwg/package.nix
@@ -18,13 +18,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libredwg";
-  version = "0.14";
+  version = "0.15";
 
   src = fetchFromGitHub {
     owner = "LibreDWG";
     repo = "libredwg";
     tag = finalAttrs.version;
-    hash = "sha256-851VivSnXs0rAUE/z32/G9EYvn6LHkyxbhL4bNh+Alo=";
+    hash = "sha256-x0kGcmbiSK4ZsxUUi3mc85JjVRmbKYBP96IQp3yXcPw=";
     fetchSubmodules = true;
   };
 
