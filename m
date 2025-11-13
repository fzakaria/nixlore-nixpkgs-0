From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ipa: krb5Full has been renamed to krb5
Date: Thu, 13 Nov 2025 16:07:58 +0000
Message-ID: <461291.patch.5857fd7fe3ba@nixpkgs.nixlore.dev>
In-Reply-To: <461291@nixpkgs.nixlore.dev>
References: <461291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461291/commits/5857fd7fe3ba0f3739fc6213f0190bf4bcf9fce9
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke as of #456065.  krb5Full rename started way back in 2022
with #201707, and I guess ipa.nix was overlooked.
---
 nixos/modules/security/ipa.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
index eded8dd6bcd2..cf015b7781e7 100644
--- a/nixos/modules/security/ipa.nix
+++ b/nixos/modules/security/ipa.nix
@@ -141,7 +141,7 @@ in
     ];
 
     environment.systemPackages = with pkgs; [
-      krb5Full
+      krb5
       freeipa
     ];
 
