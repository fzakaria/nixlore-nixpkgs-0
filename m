From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.step: Mark 25.11 package as broken
Date: Sun, 10 May 2026 08:24:28 +0000
Message-ID: <518619.patch.32caafb6702c@nixpkgs.nixlore.dev>
In-Reply-To: <518619@nixpkgs.nixlore.dev>
References: <518619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518619/commits/32caafb6702cdeddb7467fbee5d5eb045a1f5525
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Only broken in release channel
---
 pkgs/kde/gear/step/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/kde/gear/step/default.nix b/pkgs/kde/gear/step/default.nix
index 983755d21139..31c1752622bf 100644
--- a/pkgs/kde/gear/step/default.nix
+++ b/pkgs/kde/gear/step/default.nix
@@ -23,4 +23,5 @@ mkKdeDerivation {
     libqalculate
   ];
   meta.mainProgram = "step";
+  meta.broken = true;
 }
