From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nogon: add ngi team
Date: Thu, 26 Nov 2026 13:22:51 +0000
Message-ID: <593627.patch.e4c79d3e2d22@nixpkgs.nixlore.dev>
In-Reply-To: <593627@nixpkgs.nixlore.dev>
References: <593627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593627/commits/e4c79d3e2d22ffdda89056f17bff8d9ee6d4b548
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/no/nogon/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/no/nogon/package.nix b/pkgs/by-name/no/nogon/package.nix
index 88268e58cc04..3529cd57c50b 100644
--- a/pkgs/by-name/no/nogon/package.nix
+++ b/pkgs/by-name/no/nogon/package.nix
@@ -99,5 +99,6 @@ buildGoModule (finalAttrs: {
     mainProgram = "nogon";
     maintainers = with lib.maintainers; [ _4evy ];
     platforms = lib.platforms.unix;
+    teams = with lib.teams; [ ngi ];
   };
 })
