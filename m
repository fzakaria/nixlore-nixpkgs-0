From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] nixos/programs.ssh: use sessionVariables for graphic settings
Date: Fri, 05 Dec 2025 19:56:16 +0000
Message-ID: <468214.patch.fa7e2715a6c2@nixpkgs.nixlore.dev>
In-Reply-To: <468214@nixpkgs.nixlore.dev>
References: <468214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468214/commits/fa7e2715a6c2eb97f00ba45b5b9eab0533586d1b
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/ssh.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index f883abb2b62c..b5d555709e58 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -403,7 +403,7 @@ in
       fi
     '';
 
-    environment.variables.SSH_ASKPASS = lib.optionalString cfg.enableAskPassword cfg.askPassword;
+    environment.sessionVariables.SSH_ASKPASS = lib.optionalString cfg.enableAskPassword cfg.askPassword;
 
   };
 }
