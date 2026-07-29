From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] nixos-vars: add example `identity.target` to age backend
Date: Wed, 29 Jul 2026 18:52:21 +0000
Message-ID: <547171.patch.c34c368ead83@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/c34c368ead833af3456b9f32e03ca5e0a4ca626c
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
index a0cc473705ea..c2d5a6f77e12 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
@@ -89,6 +89,8 @@ in
       description = ''
         Path to the age private key file for decryption on the target machine
       '';
+
+      example = "/var/lib/nixos-vars/age.key";
     };
 
     identity.host = lib.mkOption {
