From: "leigh capili" <leigh@null.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] fluxcd: add superherointj as maintainer
Date: Fri, 01 May 2026 23:02:58 +0000
Message-ID: <515651.patch.061cbb59e8df@nixpkgs.nixlore.dev>
In-Reply-To: <515651@nixpkgs.nixlore.dev>
References: <515651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515651/commits/061cbb59e8dfe26bd2ce9d9a09c787ebb292eae5
X-GitHub-Login: stealthybox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2a991964ba6ff4eec4f2ba08f8ef04816f260cd3)
---
 pkgs/by-name/fl/fluxcd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/fluxcd/package.nix b/pkgs/by-name/fl/fluxcd/package.nix
index 3fa4efb5e2aa..e0130e52496d 100644
--- a/pkgs/by-name/fl/fluxcd/package.nix
+++ b/pkgs/by-name/fl/fluxcd/package.nix
@@ -83,6 +83,7 @@ buildGo126Module rec {
       ryan4yin
       SchahinRohani
       stealthybox
+      superherointj
     ];
     mainProgram = "flux";
   };
