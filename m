From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ricochet-refresh: add ngi team
Date: Mon, 09 Nov 2026 17:03:17 +0000
Message-ID: <585582.patch.a7d65146984e@nixpkgs.nixlore.dev>
In-Reply-To: <585582@nixpkgs.nixlore.dev>
References: <585582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585582/commits/a7d65146984e48b942b465b8d3622a0a58ab38d2
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ri/ricochet-refresh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ri/ricochet-refresh/package.nix b/pkgs/by-name/ri/ricochet-refresh/package.nix
index d7e694b9f98c..b7a7a2cebe8e 100644
--- a/pkgs/by-name/ri/ricochet-refresh/package.nix
+++ b/pkgs/by-name/ri/ricochet-refresh/package.nix
@@ -88,5 +88,6 @@ stdenv.mkDerivation (finalAttrs: {
     downloadPage = "https://github.com/blueprint-freespeech/ricochet-refresh/releases";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.linux;
+    teams = with lib.teams; [ ngi ];
   };
 })
