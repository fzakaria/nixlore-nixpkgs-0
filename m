From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-ui-canonical: 0.23.1.0 -> 0.23.1.1
Date: Tue, 01 Dec 2026 12:02:05 +0000
Message-ID: <596079.patch.c78ffdeed8a2@nixpkgs.nixlore.dev>
In-Reply-To: <596079@nixpkgs.nixlore.dev>
References: <596079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596079/commits/c78ffdeed8a2def8a424fcbd4e875ac68facd322
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b2a81c73fd52dd7920f279c315cb6d265836ca69)
---
 pkgs/by-name/in/incus-ui-canonical/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/incus-ui-canonical/package.nix b/pkgs/by-name/in/incus-ui-canonical/package.nix
index 2e53c52dc832..f3e48bb29316 100644
--- a/pkgs/by-name/in/incus-ui-canonical/package.nix
+++ b/pkgs/by-name/in/incus-ui-canonical/package.nix
@@ -20,14 +20,14 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "incus-ui-canonical";
-  version = "0.23.1.0";
+  version = "0.23.1.1";
 
   src = fetchFromGitHub {
     owner = "zabbly";
     repo = "incus-ui-canonical";
     # only use tags prefixed by incus- they are the tested fork versions
     tag = "incus-${finalAttrs.version}";
-    hash = "sha256-/2Xr3LehD6btk73LRzjeLE5UWvh6fUhC7WRJWkqcu7E=";
+    hash = "sha256-UCufz4ELS/tBhShYMilBhCM5k8unqolhc0XLiSP0+rw=";
   };
 
   offlineCache = fetchYarnDeps {
