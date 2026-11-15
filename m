From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clonehero: add changelog
Date: Sun, 15 Nov 2026 19:13:43 +0000
Message-ID: <588706.patch.7736d768a4fb@nixpkgs.nixlore.dev>
In-Reply-To: <588706@nixpkgs.nixlore.dev>
References: <588706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588706/commits/7736d768a4fbc616b7ef27ef8546f038c258d996
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clonehero/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cl/clonehero/package.nix b/pkgs/by-name/cl/clonehero/package.nix
index 6e4044a96e11..32834aef5c34 100644
--- a/pkgs/by-name/cl/clonehero/package.nix
+++ b/pkgs/by-name/cl/clonehero/package.nix
@@ -134,6 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Clone of Guitar Hero and Rockband-style games";
     homepage = "https://clonehero.net";
+    changelog = "https://clonehero.net/releases/#:~:text=v${finalAttrs.version}%20(,)";
     license = lib.licenses.unfree;
     mainProgram = "clonehero";
     maintainers = with lib.maintainers; [
