From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jack-link: 0.2.7 -> 0.2.8
Date: Sat, 10 Oct 2026 01:22:47 +0000
Message-ID: <572309.patch.0f5000a30cc7@nixpkgs.nixlore.dev>
In-Reply-To: <572309@nixpkgs.nixlore.dev>
References: <572309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572309/commits/0f5000a30cc705436d2702ea1d046f705b5cb8ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jack-link/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jack-link/package.nix b/pkgs/by-name/ja/jack-link/package.nix
index 36fbed51ef5c..6c014c6d2dfa 100644
--- a/pkgs/by-name/ja/jack-link/package.nix
+++ b/pkgs/by-name/ja/jack-link/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jack-link";
-  version = "0.2.7";
+  version = "0.2.8";
 
   src = fetchFromGitHub {
     owner = "rncbc";
     repo = "jack_link";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FaFFKcTB70UDWtst7A2JeqzSgVGDkkaRhZS3II56ndU=";
+    hash = "sha256-tEUYq8YF+VDBq8q/d43xg7rzduEzozWKdZqJB1zMqPU=";
     fetchSubmodules = true;
   };
 
