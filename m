From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tvnamer: fix build
Date: Sat, 07 Nov 2026 21:28:02 +0000
Message-ID: <584703.patch.b5ad91cb46ac@nixpkgs.nixlore.dev>
In-Reply-To: <584703@nixpkgs.nixlore.dev>
References: <584703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584703/commits/b5ad91cb46ace6844c73e1063fe52fe111bdeaee
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tv/tvnamer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tv/tvnamer/package.nix b/pkgs/by-name/tv/tvnamer/package.nix
index 5e5e3e8a940a..18ac64a6de38 100644
--- a/pkgs/by-name/tv/tvnamer/package.nix
+++ b/pkgs/by-name/tv/tvnamer/package.nix
@@ -17,6 +17,8 @@ let
           sha256 = "sha256-gTAjJpaGBF+OAeIonMHn6a5asi3dHihJqQk6s6tycOs=";
         };
 
+        patches = [ ];
+
         nativeBuildInputs = with final; [
           setuptools
         ];
