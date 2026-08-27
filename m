From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pgschema: removed commented code
Date: Thu, 27 Aug 2026 14:07:55 +0000
Message-ID: <557064.patch.d71cbf83c263@nixpkgs.nixlore.dev>
In-Reply-To: <557064@nixpkgs.nixlore.dev>
References: <557064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557064/commits/d71cbf83c26323b7de9f119cc0fe582f82aa2d29
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1f48af598978461513703805175face70df8822f)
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
