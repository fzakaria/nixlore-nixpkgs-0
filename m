From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 85/90] nixos/ldap: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:48 +0000
Message-ID: <450933.patch.8bb7f953bd65@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/8bb7f953bd657e03d613ca3f960596b5e6f63f62
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/ldap.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
index 0a25edcda9cd..1743521e5f5d 100644
--- a/nixos/modules/config/ldap.nix
+++ b/nixos/modules/config/ldap.nix
@@ -173,7 +173,7 @@ in
 
         passwordFile = mkOption {
           default = "/etc/ldap/bind.password";
-          type = types.str;
+          type = types.path;
           description = ''
             The path to a file containing the credentials to use when binding
             to the LDAP server (if not binding anonymously).
