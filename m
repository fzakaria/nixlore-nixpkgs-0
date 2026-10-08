From: "Rolando Cobis" <128267567+cRolandoJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: unify cRolandoJr identifier
Date: Thu, 08 Oct 2026 19:00:33 +0000
Message-ID: <571829.patch.abc0bb1791e5@nixpkgs.nixlore.dev>
In-Reply-To: <571829@nixpkgs.nixlore.dev>
References: <571829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571829/commits/abc0bb1791e5d3df22e428a8a93873676d38b2df
X-GitHub-Login: cRolandoJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Match the maintainer identifier used by boundary-desktop in PR #568712.
Update the ChatGPT Linux maintainer reference accordingly.

Assisted-by: Codex (OpenAI GPT-6)
---
 maintainers/maintainer-list.nix   | 2 +-
 pkgs/by-name/ch/chatgpt/linux.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 190ea8bf8cb7..0a55208fb13d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6033,7 +6033,7 @@
     githubId = 4162215;
     keys = [ { fingerprint = "CE97 9DEE 904C 26AA 3716  78C2 96A4 38F9 EE72 572F"; } ];
   };
-  crolandojr = {
+  cRolandoJr = {
     name = "Rolando Cobis";
     email = "cobiscalleja@gmail.com";
     github = "cRolandoJr";
diff --git a/pkgs/by-name/ch/chatgpt/linux.nix b/pkgs/by-name/ch/chatgpt/linux.nix
index daafedd26b5e..c04ce2a01ddc 100644
--- a/pkgs/by-name/ch/chatgpt/linux.nix
+++ b/pkgs/by-name/ch/chatgpt/linux.nix
@@ -144,7 +144,7 @@ stdenvNoCC.mkDerivation {
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
       wattmto
-      crolandojr
+      cRolandoJr
     ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
