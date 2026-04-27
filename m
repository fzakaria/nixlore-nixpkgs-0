From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/52] ttp: switch to python3Packages set from python3.pkgs
Date: Mon, 27 Apr 2026 22:09:38 +0000
Message-ID: <514227.patch.0810f78fbe41@nixpkgs.nixlore.dev>
In-Reply-To: <514227@nixpkgs.nixlore.dev>
References: <514227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514227/commits/0810f78fbe4167bcf1af823e82f143f8a9695b13
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c23edbd4a81c..bad7b443d0fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3389,7 +3389,7 @@ with pkgs;
 
   trezor-agent = with python3Packages; toPythonApplication trezor-agent;
 
-  ttp = with python3.pkgs; toPythonApplication ttp;
+  ttp = with python3Packages; toPythonApplication ttp;
 
   translatelocally-models = recurseIntoAttrs (callPackages ../misc/translatelocally-models { });
 
