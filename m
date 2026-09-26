From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/51] paperclip: pin verified Hermes stop source
Date: Sat, 26 Sep 2026 21:00:52 +0000
Message-ID: <567242.patch.61d068cfaa28@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/61d068cfaa28e9968c72826bf944cb5ad18c5e8e
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperclip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
index 735570159807..bb02d14ef477 100644
--- a/pkgs/by-name/pa/paperclip/package.nix
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -33,8 +33,8 @@ let
   src = fetchFromGitHub {
     owner = "caniko";
     repo = "paperclip";
-    rev = "7359c6356dc260c342acf478dae44eb8a0effe28";
-    hash = "sha256-TI/kcXMhlhn41J/6MaebhV5ELyKDPThkTLL81+HgHMc=";
+    rev = "666abd0ea9525e664baa6dfe7e988827143a9fa2";
+    hash = "sha256-S8u/GK/KF+fUmGSgsor6oxtFBS0TXF5wPeRQ0ocfB4k=";
   };
   runtimePath = lib.makeBinPath [
     coreutils
