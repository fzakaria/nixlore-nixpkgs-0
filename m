From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xen: mark versions older than 4.18 as EOL
Date: Fri, 12 Dec 2025 05:05:38 +0000
Message-ID: <470065.patch.c4216b1d7ed5@nixpkgs.nixlore.dev>
In-Reply-To: <470065@nixpkgs.nixlore.dev>
References: <470065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470065/commits/c4216b1d7ed539faf18d596a7899bd491aff00f9
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 147c0847caa3..03c634a84b7a 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -89,7 +89,7 @@ let
     ;
 
   # Mark versions older than minSupportedVersion as EOL.
-  minSupportedVersion = "4.17";
+  minSupportedVersion = "4.18";
 
   scriptDeps =
     let
