From: "Thibaut Smith" <thibaut.smith@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fluxcd: add maintainer videl
Date: Fri, 30 Oct 2026 18:43:59 +0000
Message-ID: <581077.patch.7d30a2d53858@nixpkgs.nixlore.dev>
In-Reply-To: <581077@nixpkgs.nixlore.dev>
References: <581077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581077/commits/7d30a2d5385828a9ef72c19cf44437a0ae786b5e
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxcd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/fluxcd/package.nix b/pkgs/by-name/fl/fluxcd/package.nix
index 3f9fd80bacca..d83c5b260abe 100644
--- a/pkgs/by-name/fl/fluxcd/package.nix
+++ b/pkgs/by-name/fl/fluxcd/package.nix
@@ -85,6 +85,7 @@ buildGoModule rec {
       ryan4yin
       SchahinRohani
       stealthybox
+      videl
     ];
     mainProgram = "flux";
   };
