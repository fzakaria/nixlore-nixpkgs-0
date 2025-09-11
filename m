From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] postcss-cli: drop alias
Date: Thu, 11 Sep 2025 15:33:32 +0000
Message-ID: <442066.patch.2201a5f43ab8@nixpkgs.nixlore.dev>
In-Reply-To: <442066@nixpkgs.nixlore.dev>
References: <442066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066/commits/2201a5f43ab87da14b3cbf9d066037efcc70e123
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postcss-cli/package.nix | 5 -----
 1 file changed, 5 deletions(-)
 delete mode 100644 pkgs/by-name/po/postcss-cli/package.nix

diff --git a/pkgs/by-name/po/postcss-cli/package.nix b/pkgs/by-name/po/postcss-cli/package.nix
deleted file mode 100644
index 5151ff426304..000000000000
--- a/pkgs/by-name/po/postcss-cli/package.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  type = "alias";
-  release = "25.05";
-  reason = "broken";
-}
