From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fluxcd: add superherointj as maintainer
Date: Sat, 07 Mar 2026 18:08:44 +0000
Message-ID: <497656.patch.2a991964ba6f@nixpkgs.nixlore.dev>
In-Reply-To: <497656@nixpkgs.nixlore.dev>
References: <497656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497656/commits/2a991964ba6ff4eec4f2ba08f8ef04816f260cd3
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxcd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/fluxcd/package.nix b/pkgs/by-name/fl/fluxcd/package.nix
index bd9af2a9fb6c..559519cf7f0f 100644
--- a/pkgs/by-name/fl/fluxcd/package.nix
+++ b/pkgs/by-name/fl/fluxcd/package.nix
@@ -83,6 +83,7 @@ buildGoModule.override { go = go_1_26; } rec {
       jlesquembre
       ryan4yin
       SchahinRohani
+      superherointj
     ];
     mainProgram = "flux";
   };
