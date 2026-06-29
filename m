From: "Caleb Maclennan" <caleb@alerque.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] teamtype: Add alerque to maintainers
Date: Mon, 29 Jun 2026 12:11:47 +0000
Message-ID: <536634.patch.97a81042913a@nixpkgs.nixlore.dev>
In-Reply-To: <536634@nixpkgs.nixlore.dev>
References: <536634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536634/commits/97a81042913adf2063de57a323e340f6df987e1c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c66d7813b812bd3f0dc890c52c274b1ad6dfcc51)
---
 pkgs/by-name/te/teamtype/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/teamtype/package.nix b/pkgs/by-name/te/teamtype/package.nix
index e3cc9c0df571..b3b62a3b892a 100644
--- a/pkgs/by-name/te/teamtype/package.nix
+++ b/pkgs/by-name/te/teamtype/package.nix
@@ -50,8 +50,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "teamtype";
     teams = [ lib.teams.ngi ];
     maintainers = with lib.maintainers; [
-      prince213
+      alerque
       ethancedwards8
+      prince213
     ];
   };
 })
