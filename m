From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bob-nvim: 4.2.0 -> 4.3.0
Date: Fri, 30 Oct 2026 22:43:02 +0000
Message-ID: <581168.patch.5711dd871dd5@nixpkgs.nixlore.dev>
In-Reply-To: <581168@nixpkgs.nixlore.dev>
References: <581168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581168/commits/5711dd871dd52234db8012df814d206c5828c7e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bob-nvim/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bob-nvim/package.nix b/pkgs/by-name/bo/bob-nvim/package.nix
index e1edcd3b4afc..9d33a556ea31 100644
--- a/pkgs/by-name/bo/bob-nvim/package.nix
+++ b/pkgs/by-name/bo/bob-nvim/package.nix
@@ -8,18 +8,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bob";
-  version = "4.2.0";
+  version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "MordechaiHadad";
     repo = "bob";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fvMs4AWSpY33oxiBBCYWVIfTC/RNuDI57nnAO+awfEw=";
+    hash = "sha256-UvKVbFwqiPr2plFRUxpnSH8b8u5ku8F2r5urw/JQty0=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
 
-  cargoHash = "sha256-jIZaGTqqqS4c9ZSKHqbl5ozbtlOVrmDWS+dT4veP9ww=";
+  cargoHash = "sha256-W7IJu1PX4+g1qLL6MaPfJyoNdVdzTsYkSV5fGZNJoMk=";
 
   doCheck = false;
 
