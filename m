From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] all-the-package-names: 2.0.2613 -> 2.0.2625
Date: Sun, 15 Nov 2026 17:20:20 +0000
Message-ID: <588672.patch.a29ff4672743@nixpkgs.nixlore.dev>
In-Reply-To: <588672@nixpkgs.nixlore.dev>
References: <588672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588672/commits/a29ff46727439fb0e072eab50447280c5a1502da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/all-the-package-names/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/all-the-package-names/package.nix b/pkgs/by-name/al/all-the-package-names/package.nix
index 16b31ac6cd65..2e4c5be8e8e3 100644
--- a/pkgs/by-name/al/all-the-package-names/package.nix
+++ b/pkgs/by-name/al/all-the-package-names/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage rec {
   pname = "all-the-package-names";
-  version = "2.0.2613";
+  version = "2.0.2625";
 
   src = fetchFromGitHub {
     owner = "nice-registry";
     repo = "all-the-package-names";
     tag = "v${version}";
-    hash = "sha256-5+TGmDIlI+YjbCUlq4MDWyKceEZRPaftg6kmd7lkG40=";
+    hash = "sha256-nv0mP7WQnSx43Ofb72vvP5WCI0C/ZD/sDkPPpps4rqs=";
   };
 
-  npmDepsHash = "sha256-RqmovxaQ3hB5K8YdXpUnAMAvJzCXNdnRYYvvuXVnJEU=";
+  npmDepsHash = "sha256-LnXdTgVRMONAwZwvoFcQvjgMNbk5ibQ3/5ISWhFM59I=";
 
   passthru.updateScript = nix-update-script { };
 
