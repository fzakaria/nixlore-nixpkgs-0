From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] openscad-unstable: 2021.01-unstable-2026-07-20 -> 2026.11-RC1-unstable-2026-11-25
Date: Thu, 26 Nov 2026 19:48:20 +0000
Message-ID: <593792.patch.3a332fb35897@nixpkgs.nixlore.dev>
In-Reply-To: <593792@nixpkgs.nixlore.dev>
References: <593792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593792/commits/3a332fb358971302bad5cb7a1312065f270520fe
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscad-unstable/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
index 8ec92d077b71..4fc236471740 100644
--- a/pkgs/by-name/op/openscad-unstable/package.nix
+++ b/pkgs/by-name/op/openscad-unstable/package.nix
@@ -57,13 +57,13 @@ let
 in
 clangStdenv.mkDerivation rec {
   pname = "openscad-unstable";
-  unstable_date = "2026-07-20";
-  version = "2021.01-unstable-${unstable_date}";
+  unstable_date = "2026-11-25";
+  version = "2026.11-RC1-unstable-${unstable_date}";
   src = fetchFromGitHub {
     owner = "openscad";
     repo = "openscad";
-    rev = "e4fdec49730103274a4e21c2390b9a12882f01aa";
-    hash = "sha256-9bPz6iVbUHeFp2uQiVVFYze24IN4skesP45TBBbr8Vk=";
+    rev = "6ea4937838eaa39e0657a72fc3324e94c1b175f4";
+    hash = "sha256-EmdvFoDPyDcbvYjo6dXb9EkEXxOxzKMYaEtgDGTR2fo=";
     fetchSubmodules = true; # Only really need sanitizers-cmake and MCAD and manifold
   };
 
