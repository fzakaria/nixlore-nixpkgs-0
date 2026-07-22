From: "Salva HG" <salva.hg@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pam: improve oo7 module description
Date: Wed, 22 Jul 2026 00:00:11 +0000
Message-ID: <544377.patch.577812d11a78@nixpkgs.nixlore.dev>
In-Reply-To: <544377@nixpkgs.nixlore.dev>
References: <544377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544377/commits/577812d11a788b95dd62a6672fb3f9e091570a73
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous description was not coherent with the text that is added by `lib.mkEnableOption`
---
 nixos/modules/security/pam.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index f79d7fdafea7..db800be0dcce 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -686,9 +686,10 @@ let
 
         oo7 = {
           enable = lib.mkEnableOption ''
-            automatically unlock the user's default Session Keyring using pam_oo7.
-            If the user's login password does not match their keyring password,
-            oo7 will prompt separately after login.
+            oo7's pam module, which automatically unlocks the user's default
+            Session Keyring using pam_oo7. If the user's login password does
+            not match their keyring password, oo7 may prompt separately
+            after login
           '';
         };
 
