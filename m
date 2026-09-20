From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tela-icon-theme: 2025-02-10 -> 2026-07-07, add novalkun as maintainer
Date: Sun, 20 Sep 2026 15:26:01 +0000
Message-ID: <565267.patch.0828aa7d382b@nixpkgs.nixlore.dev>
In-Reply-To: <565267@nixpkgs.nixlore.dev>
References: <565267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565267/commits/0828aa7d382b1f2e8abda9a1750a218b19fee55c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5)
(cherry picked from commit b382efdf44e9c3a88b149c391559d2a758071fb0)
---
 pkgs/by-name/te/tela-icon-theme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/tela-icon-theme/package.nix b/pkgs/by-name/te/tela-icon-theme/package.nix
index 5d9d9ed04f69..efc228fc2662 100644
--- a/pkgs/by-name/te/tela-icon-theme/package.nix
+++ b/pkgs/by-name/te/tela-icon-theme/package.nix
@@ -11,13 +11,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "tela-icon-theme";
-  version = "2025-02-10";
+  version = "2026-07-07";
 
   src = fetchFromGitHub {
     owner = "vinceliuice";
     repo = "tela-icon-theme";
     rev = version;
-    hash = "sha256-ufjKFlKJnmNwD2m1w+7JSBQij6ltxXWCpUEvVxECS98=";
+    hash = "sha256-jadkfS39N51fYouxn7xFQ29BZOY0ccpKJY0Br4s/Guo=";
   };
 
   nativeBuildInputs = [
@@ -57,6 +57,6 @@ stdenvNoCC.mkDerivation rec {
     license = lib.licenses.gpl3Only;
     # darwin systems use case-insensitive filesystems that cause hash mismatches
     platforms = lib.subtractLists lib.platforms.darwin lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.novalkun ];
   };
 }
