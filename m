From: "Giacomo Di Clerico" <giacomodiclerico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opencode: add MishowHD as maintainer
Date: Sat, 28 Nov 2026 20:40:20 +0000
Message-ID: <594706.patch.1860ccaa2204@nixpkgs.nixlore.dev>
In-Reply-To: <594706@nixpkgs.nixlore.dev>
References: <594706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594706/commits/1860ccaa220424b08f904fc8e4759940b4d291b0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c0a6053170e1b5a16771dd8f8333449aa66d4527)
---
 pkgs/by-name/op/opencode/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 9e65497b68aa..442785ede38b 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -230,6 +230,7 @@ stdenv.mkDerivation (finalAttrs: {
       delafthi
       DuskyElf
       graham33
+      MishowHD
       xiaoxiangmoe
     ];
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
