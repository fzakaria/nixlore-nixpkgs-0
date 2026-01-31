From: "Wolfgang Jeltsch" <wolfgang@jeltsch.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam: add missing article to the `security.pam.enableUMask` docs
Date: Sat, 31 Jan 2026 11:04:29 +0000
Message-ID: <485594.patch.8a77a297cd6c@nixpkgs.nixlore.dev>
In-Reply-To: <485594@nixpkgs.nixlore.dev>
References: <485594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485594/commits/8a77a297cd6c024e0ff1162ef55f99af37590bbf
X-GitHub-Login: jeltsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index def4227d34ce..01b5603dbf2d 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -2249,7 +2249,7 @@ in
       };
     };
 
-    security.pam.enableUMask = lib.mkEnableOption "umask PAM module";
+    security.pam.enableUMask = lib.mkEnableOption "the umask PAM module";
 
     security.pam.enableFscrypt = lib.mkEnableOption ''
       fscrypt, to automatically unlock directories with the user's login password.
