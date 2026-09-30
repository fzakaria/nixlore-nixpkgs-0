From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/28] samba: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:28 +0000
Message-ID: <568700.patch.b83855f0aec4@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/b83855f0aec43e8e96461b89bcc9a291ee483f14
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/samba/4.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 7e3454207f77..997d34006ce2 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -378,5 +378,6 @@ stdenv.mkDerivation (finalAttrs: {
       "smbclient"
       "wbclient"
     ];
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "samba" finalAttrs.version;
   };
 })
