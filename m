From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nimlsp: add meta.mainProgram
Date: Sat, 19 Jul 2025 12:30:42 +0000
Message-ID: <426657.patch.043845e49aab@nixpkgs.nixlore.dev>
In-Reply-To: <426657@nixpkgs.nixlore.dev>
References: <426657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426657/commits/043845e49aabc99d944200744b5f709b86eac405
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nimlsp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nimlsp/package.nix b/pkgs/by-name/ni/nimlsp/package.nix
index 27ea08a57161..1e01f33bb859 100644
--- a/pkgs/by-name/ni/nimlsp/package.nix
+++ b/pkgs/by-name/ni/nimlsp/package.nix
@@ -57,6 +57,7 @@ buildNimPackage' (finalAttrs: {
     description = "Language Server Protocol implementation for Nim";
     homepage = "https://github.com/PMunch/nimlsp";
     license = lib.licenses.mit;
+    mainProgram = "nimlsp";
     maintainers = with lib.maintainers; [ xtrayambak ];
   };
 })
