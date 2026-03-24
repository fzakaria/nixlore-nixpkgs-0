From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/tests/radicle: add defelo as maintainer
Date: Tue, 24 Mar 2026 11:13:33 +0000
Message-ID: <503003.patch.cec4492d7bdd@nixpkgs.nixlore.dev>
In-Reply-To: <503003@nixpkgs.nixlore.dev>
References: <503003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503003/commits/cec4492d7bddfc895668df78546cd82907e2287b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 392642c7db3b99a0754028297f4a523410bdfbfc)
---
 nixos/tests/radicle.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/radicle.nix b/nixos/tests/radicle.nix
index d3c1136a70bf..174d3d48b50d 100644
--- a/nixos/tests/radicle.nix
+++ b/nixos/tests/radicle.nix
@@ -65,6 +65,7 @@ in
 
   meta = with pkgs.lib.maintainers; {
     maintainers = [
+      defelo
       julm
       lorenzleutgeb
     ];
