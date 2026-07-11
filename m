From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tabby-agent: adopt
Date: Sat, 11 Jul 2026 23:21:46 +0000
Message-ID: <540899.patch.c1d849f2ba68@nixpkgs.nixlore.dev>
In-Reply-To: <540899@nixpkgs.nixlore.dev>
References: <540899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540899/commits/c1d849f2ba68ae6dfdd97a8ca0e8ddce077d2127
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d9f2553da8dc567f0ca9593199e41c31eef84565)
---
 pkgs/by-name/ta/tabby-agent/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tabby-agent/package.nix b/pkgs/by-name/ta/tabby-agent/package.nix
index 38cebb8dfbac..f53f6d877d11 100644
--- a/pkgs/by-name/ta/tabby-agent/package.nix
+++ b/pkgs/by-name/ta/tabby-agent/package.nix
@@ -69,6 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Language server used to communicate with Tabby server";
     mainProgram = "tabby-agent";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.skohtv ];
   };
 })
