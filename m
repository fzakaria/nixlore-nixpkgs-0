From: "Reylak" <ANGULO18112008@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] refined commit
Date: Wed, 15 Oct 2025 13:18:54 +0000
Message-ID: <452256.patch.d6a7188121a0@nixpkgs.nixlore.dev>
In-Reply-To: <452256@nixpkgs.nixlore.dev>
References: <452256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452256/commits/d6a7188121a0a1525e97e4b3076bc1dc293c4a80
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sg/sglauncher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sg/sglauncher/package.nix b/pkgs/by-name/sg/sglauncher/package.nix
index db1a7a8fb7fb..363cbbd1e0ec 100644
--- a/pkgs/by-name/sg/sglauncher/package.nix
+++ b/pkgs/by-name/sg/sglauncher/package.nix
@@ -24,10 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
     cp sglauncher $out/bin
   '';
 
-  meta = with pkgs.lib; {
+  meta = {
     description = "Simple GTK Launcher";
     homepage = "https://codeberg.org/ItsZariep/SGLauncher";
-    license = licenses.gpl3Only;
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ reylak ];
     mainProgram = "sglauncher";
   })
