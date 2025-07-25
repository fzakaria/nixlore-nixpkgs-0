From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owi: 0.2-unstable-2025-07-11 -> 0.2-unstable-2025-07-23
Date: Fri, 25 Jul 2025 16:21:36 +0000
Message-ID: <428381.patch.71f0179a2456@nixpkgs.nixlore.dev>
In-Reply-To: <428381@nixpkgs.nixlore.dev>
References: <428381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428381/commits/71f0179a2456f1f642b26a58cd8083e10ef42179
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ow/owi/package.nix b/pkgs/by-name/ow/owi/package.nix
index 4b306120a697..d1e52452ccac 100644
--- a/pkgs/by-name/ow/owi/package.nix
+++ b/pkgs/by-name/ow/owi/package.nix
@@ -15,14 +15,14 @@ let
 in
 ocamlPackages.buildDunePackage rec {
   pname = "owi";
-  version = "0.2-unstable-2025-07-11";
+  version = "0.2-unstable-2025-07-23";
 
   src = fetchFromGitHub {
     owner = "ocamlpro";
     repo = "owi";
-    rev = "be3d93320dcbf7d4e991f9b240ff490b5a1b0acc";
+    rev = "bcebeb15de0a4968d1cb59970ee4a0c635e78bf4";
     fetchSubmodules = true;
-    hash = "sha256-yc/f/N+smGk3NwtZnP/k4ISN3mvp1GL9VTcjgosbQJw=";
+    hash = "sha256-MOgh5Q5Ai1Nk8DllUswiOk+Qu+hMRp7Q6mYPNSUs/1A=";
   };
 
   nativeBuildInputs = with ocamlPackages; [
