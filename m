From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] postgresqlPackages.anonymizer: add anish as maintainer
Date: Thu, 24 Sep 2026 09:44:22 +0000
Message-ID: <566457.patch.dee3a00252d7@nixpkgs.nixlore.dev>
In-Reply-To: <566457@nixpkgs.nixlore.dev>
References: <566457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566457/commits/dee3a00252d7f5c27150c23fe1b8e026f100539a
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/servers/sql/postgresql/ext/anonymizer.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/sql/postgresql/ext/anonymizer.nix b/pkgs/servers/sql/postgresql/ext/anonymizer.nix
index 66cb792244e8..5b787b577ebe 100644
--- a/pkgs/servers/sql/postgresql/ext/anonymizer.nix
+++ b/pkgs/servers/sql/postgresql/ext/anonymizer.nix
@@ -53,6 +53,7 @@ buildPgrxExtension (finalAttrs: {
     maintainers = with lib.maintainers; [
       leona
       osnyx
+      anish
     ];
     license = lib.licenses.postgresql;
   };
