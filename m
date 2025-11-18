From: "Samae" <eeva@samae>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atlantis: drop maintainer
Date: Tue, 18 Nov 2025 08:32:49 +0000
Message-ID: <462824.patch.da95b1136136@nixpkgs.nixlore.dev>
In-Reply-To: <462824@nixpkgs.nixlore.dev>
References: <462824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462824/commits/da95b1136136f774e96eb520ec8be34a15a829fb
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not using atlantis anymore, and too little time to correctly take
maintenance ownership for this software
---
 pkgs/by-name/at/atlantis/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/at/atlantis/package.nix b/pkgs/by-name/at/atlantis/package.nix
index 0b37964f4cf0..e8df458d7a5c 100644
--- a/pkgs/by-name/at/atlantis/package.nix
+++ b/pkgs/by-name/at/atlantis/package.nix
@@ -35,6 +35,6 @@ buildGoModule (finalAttrs: {
     description = "Terraform Pull Request Automation";
     mainProgram = "atlantis";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ jpotier ];
+    maintainers = [ ];
   };
 })
