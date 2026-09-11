From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akku: 1.1.0-unstable-2026-07-08 -> 1.1.0-unstable-2026-09-06
Date: Fri, 11 Sep 2026 14:24:12 +0000
Message-ID: <562308.patch.a7e9d334fd04@nixpkgs.nixlore.dev>
In-Reply-To: <562308@nixpkgs.nixlore.dev>
References: <562308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562308/commits/a7e9d334fd04e158e5f8d81503fe9fbacd2b2d1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/akku/akku.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/akku/akku.nix b/pkgs/tools/package-management/akku/akku.nix
index aa8defc28db2..819235fa27cd 100644
--- a/pkgs/tools/package-management/akku/akku.nix
+++ b/pkgs/tools/package-management/akku/akku.nix
@@ -23,13 +23,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "akku";
-  version = "1.1.0-unstable-2026-07-08";
+  version = "1.1.0-unstable-2026-09-06";
 
   src = fetchFromGitLab {
     owner = "akkuscm";
     repo = "akku";
-    rev = "43bc5fb8df0fc0907568a1a072ebc48b90a43933";
-    sha256 = "sha256-42QQIcWK2dnYZ4zrOh7k8JJe14VgoNI89YYCywtpueo=";
+    rev = "8335e69c5a7ff140f164e48801ae6125ac0325b6";
+    sha256 = "sha256-Vdfiv0UdQNhWGXvnYKb2r22Y8Vb0naNPNiDIINQXeME=";
   };
 
   nativeBuildInputs = [
