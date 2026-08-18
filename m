From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pgschema: removed commented code
Date: Tue, 18 Aug 2026 23:50:05 +0000
Message-ID: <554117.patch.1f48af598978@nixpkgs.nixlore.dev>
In-Reply-To: <554117@nixpkgs.nixlore.dev>
References: <554117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554117/commits/1f48af598978461513703805175face70df8822f
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgschema/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgschema/package.nix b/pkgs/by-name/pg/pgschema/package.nix
index 6d826859b09f..397d3bb6a2c7 100644
--- a/pkgs/by-name/pg/pgschema/package.nix
+++ b/pkgs/by-name/pg/pgschema/package.nix
@@ -29,8 +29,6 @@ buildGoModule (finalAttrs: {
     "-w"
     "-X"
     "github.com/pgplex/pgschema/cmd.GitCommit=${finalAttrs.src.rev}"
-    # "-X"
-    # "github.com/pgplex/pgschema/cmd.BuildDate=${buildDate}"
     "-X"
     "github.com/pgplex/pgschema/internal/postgres.binariesPath=${postgresql}"
   ];
