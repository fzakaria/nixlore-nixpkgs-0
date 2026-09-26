From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/51] paperclip: pin unused-native-cancel recovery fix
Date: Sat, 26 Sep 2026 21:01:02 +0000
Message-ID: <567242.patch.99507975ee1e@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/99507975ee1eb2d602d2ac52a05a6759ecf829ac
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperclip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
index 63bba8b078b7..004a87ca1b70 100644
--- a/pkgs/by-name/pa/paperclip/package.nix
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -33,8 +33,8 @@ let
   src = fetchFromGitHub {
     owner = "caniko";
     repo = "paperclip";
-    rev = "3a349524fc089d15c2040269116c114fc40d1a5f";
-    hash = "sha256-KSfxnG1+MZLsUp8i1GZcn6Sj4HhETsHazPOKtc/3NfQ=";
+    rev = "7b084ce64867ed9f617d2d265f506eaee0e12554";
+    hash = "sha256-hbWU7j6TzacR6ZONwKrmuvr3DWCojATW8fpxpzYTYT4=";
   };
   runtimePath = lib.makeBinPath [
     coreutils
