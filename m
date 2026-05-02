From: "Jappie3" <jappie3+git@jappie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rspamd: set meta.mainProgram
Date: Sat, 02 May 2026 13:36:35 +0000
Message-ID: <515869.patch.f6ead02a6f99@nixpkgs.nixlore.dev>
In-Reply-To: <515869@nixpkgs.nixlore.dev>
References: <515869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515869/commits/f6ead02a6f99d9aa81bdd452070fcca6fc93f9c2
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rspamd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rs/rspamd/package.nix b/pkgs/by-name/rs/rspamd/package.nix
index b1a8f727b71f..d02c785882c1 100644
--- a/pkgs/by-name/rs/rspamd/package.nix
+++ b/pkgs/by-name/rs/rspamd/package.nix
@@ -114,6 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
       fpletz
       lewo
     ];
+    mainProgram = "rspamd";
     platforms = with lib.platforms; linux;
   };
 })
