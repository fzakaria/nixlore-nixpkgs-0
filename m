From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.warp-lang: 1.19.0 -> 1.20.0
Date: Mon, 07 Dec 2026 10:40:32 +0000
Message-ID: <598703.patch.db30c1a4b1b9@nixpkgs.nixlore.dev>
In-Reply-To: <598703@nixpkgs.nixlore.dev>
References: <598703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598703/commits/db30c1a4b1b970be75e8b1668b37454b1a942791
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/warp-lang/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
index 034ffcd1e811..fac3e81ed75e 100644
--- a/pkgs/development/python-modules/warp-lang/default.nix
+++ b/pkgs/development/python-modules/warp-lang/default.nix
@@ -45,14 +45,14 @@ let
 in
 buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
   pname = "warp-lang";
-  version = "1.19.0";
+  version = "1.20.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "warp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I5x5dx5N1QdRVHHJ18lYC+FObpT/oTzAWuHhA3FE+Sw=";
+    hash = "sha256-5oN4jW+F10ZjN5/z2px1/cWbRHqStGn9h8jOLXiXYnY=";
   };
 
   postPatch = ''
