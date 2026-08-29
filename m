From: "AhmedAmrNabil" <ahmedamr24680@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ricochet-refresh: update meta attributes
Date: Sat, 29 Aug 2026 01:50:04 +0000
Message-ID: <557579.patch.7a52b09e7b9f@nixpkgs.nixlore.dev>
In-Reply-To: <557579@nixpkgs.nixlore.dev>
References: <557579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557579/commits/7a52b09e7b9f588ae4ec0e96d26ead68f8c11720
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add ngi team
---
 pkgs/by-name/ri/ricochet-refresh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ri/ricochet-refresh/package.nix b/pkgs/by-name/ri/ricochet-refresh/package.nix
index c0ff2a09d0ef..d561aa44cc9c 100644
--- a/pkgs/by-name/ri/ricochet-refresh/package.nix
+++ b/pkgs/by-name/ri/ricochet-refresh/package.nix
@@ -86,5 +86,6 @@ stdenv.mkDerivation (finalAttrs: {
     downloadPage = "https://github.com/blueprint-freespeech/ricochet-refresh/releases";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.linux;
+    teams = with lib.teams; [ ngi ];
   };
 })
