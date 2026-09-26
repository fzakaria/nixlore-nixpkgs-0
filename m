From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/51] paperclip: pin pre-selection cancellation settlement fix
Date: Sat, 26 Sep 2026 21:01:04 +0000
Message-ID: <567242.patch.c948f0cc92c6@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/c948f0cc92c6ad64c27cdb667c3f409c32b935a6
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperclip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
index 004a87ca1b70..515893367d13 100644
--- a/pkgs/by-name/pa/paperclip/package.nix
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -33,8 +33,8 @@ let
   src = fetchFromGitHub {
     owner = "caniko";
     repo = "paperclip";
-    rev = "7b084ce64867ed9f617d2d265f506eaee0e12554";
-    hash = "sha256-hbWU7j6TzacR6ZONwKrmuvr3DWCojATW8fpxpzYTYT4=";
+    rev = "9dbfbbc727f475fea889118b0a3db36ee6bef834";
+    hash = "sha256-KX4t7SiyMGblx/eF8YDDpe0ikefiigTZa7wmdEJlcK4=";
   };
   runtimePath = lib.makeBinPath [
     coreutils
