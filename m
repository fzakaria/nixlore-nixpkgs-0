From: =?utf-8?q?Andr=C3=A9_Kugland?= <kugland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flood-for-transmission: 2024-11-16T12-26-17 -> 2025-07-19T10-51-22
Date: Sat, 02 Aug 2025 23:05:48 +0000
Message-ID: <430489.patch.5eb23fe21b75@nixpkgs.nixlore.dev>
In-Reply-To: <430489@nixpkgs.nixlore.dev>
References: <430489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430489/commits/5eb23fe21b75a92bbb1843378d1a3ab3b781f6a1
X-GitHub-Login: kugland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flood-for-transmission/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flood-for-transmission/package.nix b/pkgs/by-name/fl/flood-for-transmission/package.nix
index d4e4877e5af5..2f096ffd4895 100644
--- a/pkgs/by-name/fl/flood-for-transmission/package.nix
+++ b/pkgs/by-name/fl/flood-for-transmission/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage rec {
   pname = "flood-for-transmission";
-  version = "2024-11-16T12-26-17";
+  version = "2025-07-19T10-51-22";
 
   src = fetchFromGitHub {
     owner = "johman10";
     repo = "flood-for-transmission";
     tag = version;
-    hash = "sha256-OED2Ypi1V+wwnJ5KFVRbJAyh/oTYs90E6uhSnSwJwJU=";
+    hash = "sha256-2oHEVvZZcxH9RBKreaiwFKp7Iu5ijYdpXdgVknCxwKw=";
   };
 
-  npmDepsHash = "sha256-J3gRzvSXXyoS0OoLrTSV1vBSupFqky0Jt99nyz+hy1k=";
+  npmDepsHash = "sha256-IUdsUGsm6yAbXqf4UGkz1VPa366TnWsTakkbywbLeTU=";
 
   strictDeps = true;
 
