From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] json2ts: set pname
Date: Sun, 01 Feb 2026 00:52:19 +0000
Message-ID: <485782.patch.48b624b5b6e6@nixpkgs.nixlore.dev>
In-Reply-To: <485782@nixpkgs.nixlore.dev>
References: <485782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485782/commits/48b624b5b6e669a349a9bf2b5ffa4824d506e239
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/json2ts/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/js/json2ts/package.nix b/pkgs/by-name/js/json2ts/package.nix
index 5797c9125499..55078689549d 100644
--- a/pkgs/by-name/js/json2ts/package.nix
+++ b/pkgs/by-name/js/json2ts/package.nix
@@ -5,7 +5,7 @@
   jq,
 }:
 buildNpmPackage {
-  name = "json2ts";
+  pname = "json2ts";
   version = "15.0.2";
   src = fetchFromGitHub {
     owner = "bcherny";
