From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] eternal-terminal: add tomasrivera as maintainer
Date: Sun, 02 Aug 2026 15:45:53 +0000
Message-ID: <548459.patch.0873cf0dae3a@nixpkgs.nixlore.dev>
In-Reply-To: <548459@nixpkgs.nixlore.dev>
References: <548459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548459/commits/0873cf0dae3ac59b8efc64063203aae544127031
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/eternal-terminal/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/et/eternal-terminal/package.nix b/pkgs/by-name/et/eternal-terminal/package.nix
index 9068f6dc7d01..399483fe5e6e 100644
--- a/pkgs/by-name/et/eternal-terminal/package.nix
+++ b/pkgs/by-name/et/eternal-terminal/package.nix
@@ -58,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       jshort
+      tomasrivera
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
