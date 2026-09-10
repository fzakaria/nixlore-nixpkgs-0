From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] czkawka: 12.0.1 -> 12.0.2
Date: Thu, 10 Sep 2026 03:21:12 +0000
Message-ID: <561793.patch.4076baa97ba1@nixpkgs.nixlore.dev>
In-Reply-To: <561793@nixpkgs.nixlore.dev>
References: <561793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561793/commits/4076baa97ba1f0812fa6a83bd64eaf722aa8474e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cz/czkawka/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cz/czkawka/package.nix b/pkgs/by-name/cz/czkawka/package.nix
index ea58aa763856..5f184d7be4d8 100644
--- a/pkgs/by-name/cz/czkawka/package.nix
+++ b/pkgs/by-name/cz/czkawka/package.nix
@@ -30,16 +30,16 @@
 let
   self = rustPlatform.buildRustPackage {
     pname = "czkawka";
-    version = "12.0.1";
+    version = "12.0.2";
 
     src = fetchFromGitHub {
       owner = "qarmin";
       repo = "czkawka";
       tag = self.version;
-      hash = "sha256-nRXmRt+yJjOEffyyuWI/mCp+l4bxBJbJzIf3Nj7I1AU=";
+      hash = "sha256-adatuaG4sR1OJkjJdVgzm+wYqDAYBjId/thQj5rs3nI=";
     };
 
-    cargoHash = "sha256-oGgQqACKp4RGkowPJARPWEpfWuSz1FFucMY/Mykz970=";
+    cargoHash = "sha256-nTqzQrEWqN89XjQ4bgdCfWAXdyfB7UTQ3tAuL7LtNhA=";
 
     nativeBuildInputs = [
       gobject-introspection
