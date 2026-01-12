From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] disktui: 1.2.0 -> 1.3.0
Date: Mon, 12 Jan 2026 20:33:24 +0000
Message-ID: <479475.patch.ebb4168e1f13@nixpkgs.nixlore.dev>
In-Reply-To: <479475@nixpkgs.nixlore.dev>
References: <479475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479475/commits/ebb4168e1f13d3d26baeb24c7f0dd7a1cec17b18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/disktui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/disktui/package.nix b/pkgs/by-name/di/disktui/package.nix
index 07d6322e8557..a96d1833ab43 100644
--- a/pkgs/by-name/di/disktui/package.nix
+++ b/pkgs/by-name/di/disktui/package.nix
@@ -5,14 +5,14 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "disktui";
-  version = "1.2.0";
+  version = "1.3.0";
   src = fetchFromGitHub {
     owner = "Maciejonos";
     repo = "disktui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FDpdOpyvdU2Uw22am/Vkdls+s6ZdmodNt3WAQd8L53I=";
+    hash = "sha256-C0skZF7fP7Qx5o+q9bUitgnBB9tBh1J4JdGyn8oQ/Rc=";
   };
-  cargoHash = "sha256-CBSd/zeThyhmsaKx8Pg+u14QEQVq5nPLcRKet9n8WC8=";
+  cargoHash = "sha256-/4H4GSER/HBFElu6aNeyHkH1kqBd9DhoTXRkOxPrNSU=";
 
   meta = {
     description = "TUI for disk management on Linux";
