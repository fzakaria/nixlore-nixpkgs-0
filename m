From: "Konstantin Alekseev" <konstantin@kotify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] playwright-mcp: no auto update
Date: Mon, 29 Jun 2026 11:08:22 +0000
Message-ID: <536618.patch.da43a1623e87@nixpkgs.nixlore.dev>
In-Reply-To: <536618@nixpkgs.nixlore.dev>
References: <536618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536618/commits/da43a1623e87b1f9d5edc1fe6ecf966f2e12a8cf
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/playwright-mcp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pl/playwright-mcp/package.nix b/pkgs/by-name/pl/playwright-mcp/package.nix
index e91874fbb6d2..c30056f8b5bc 100644
--- a/pkgs/by-name/pl/playwright-mcp/package.nix
+++ b/pkgs/by-name/pl/playwright-mcp/package.nix
@@ -8,6 +8,7 @@
 }:
 buildNpmPackage rec {
   pname = "playwright-mcp";
+  # nixpkgs-update: no auto update
   version = "0.0.76";
 
   src = fetchFromGitHub {
