From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxysql: Drop maintenance
Date: Fri, 09 Jan 2026 17:37:38 +0000
Message-ID: <478477.patch.726393fc9913@nixpkgs.nixlore.dev>
In-Reply-To: <478477@nixpkgs.nixlore.dev>
References: <478477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478477/commits/726393fc99130b75c0fe9dde8d25167685970d6e
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not using this anymore and no further interest in maintaining the
package
---
 pkgs/by-name/pr/proxysql/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pr/proxysql/package.nix b/pkgs/by-name/pr/proxysql/package.nix
index 1e05c1408633..885bf4d5de3d 100644
--- a/pkgs/by-name/pr/proxysql/package.nix
+++ b/pkgs/by-name/pr/proxysql/package.nix
@@ -227,7 +227,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "proxysql";
     homepage = "https://proxysql.com/";
     license = with lib.licenses; [ gpl3Only ];
-    teams = [ lib.teams.helsinki-systems ];
     platforms = lib.platforms.unix;
   };
 })
