From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ea: set meta.mainProgram
Date: Mon, 23 Feb 2026 13:03:40 +0000
Message-ID: <493312.patch.f7216349aeed@nixpkgs.nixlore.dev>
In-Reply-To: <493312@nixpkgs.nixlore.dev>
References: <493312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493312/commits/f7216349aeedbc75d4d53001a20a610cc3174538
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/ea/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ea/ea/package.nix b/pkgs/by-name/ea/ea/package.nix
index a6f0fea7d4d7..107c19da4cc9 100644
--- a/pkgs/by-name/ea/ea/package.nix
+++ b/pkgs/by-name/ea/ea/package.nix
@@ -45,5 +45,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/dduan/ea";
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [ deejayem ];
+    mainProgram = "ea";
   };
 })
