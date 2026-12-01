From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-ui-canonical: 0.23.1.0 -> 0.23.1.1
Date: Tue, 01 Dec 2026 05:29:18 +0000
Message-ID: <595949.patch.b2a81c73fd52@nixpkgs.nixlore.dev>
In-Reply-To: <595949@nixpkgs.nixlore.dev>
References: <595949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595949/commits/b2a81c73fd52dd7920f279c315cb6d265836ca69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
