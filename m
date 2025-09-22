From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rio: update meta.homepage
Date: Mon, 22 Sep 2025 01:07:07 +0000
Message-ID: <445112.patch.aa6cfa5966ac@nixpkgs.nixlore.dev>
In-Reply-To: <445112@nixpkgs.nixlore.dev>
References: <445112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445112/commits/aa6cfa5966acf7338df3a8cadc0378d7cbbf4de0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6a81b216e3df102654955f82d0e131ce22cea534)
---
 pkgs/by-name/ri/rio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/rio/package.nix b/pkgs/by-name/ri/rio/package.nix
index 11934a482fcb..188035817551 100644
--- a/pkgs/by-name/ri/rio/package.nix
+++ b/pkgs/by-name/ri/rio/package.nix
@@ -133,7 +133,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = {
     description = "Hardware-accelerated GPU terminal emulator powered by WebGPU";
-    homepage = "https://raphamorim.io/rio";
+    homepage = "https://rioterm.com/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       tornax
