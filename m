From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pricehist: add maintainer iedame
Date: Mon, 03 Nov 2025 10:47:01 +0000
Message-ID: <458066.patch.155902fd845c@nixpkgs.nixlore.dev>
In-Reply-To: <458066@nixpkgs.nixlore.dev>
References: <458066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458066/commits/155902fd845cb929fb5659d1b5eb38522ca55371
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pricehist/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/pricehist/package.nix b/pkgs/by-name/pr/pricehist/package.nix
index da36ed23a92d..c0c3cc35706a 100644
--- a/pkgs/by-name/pr/pricehist/package.nix
+++ b/pkgs/by-name/pr/pricehist/package.nix
@@ -41,6 +41,7 @@ python3Packages.buildPythonApplication rec {
     description = "Command-line tool for fetching and formatting historical price data, with support for multiple data sources and output formats";
     homepage = "https://gitlab.com/chrisberkhout/pricehist";
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ iedame ];
     mainProgram = "pricehist";
   };
 }
