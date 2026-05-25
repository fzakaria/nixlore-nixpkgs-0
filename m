From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.vilfo-api-client: add changelog
Date: Mon, 25 May 2026 19:57:25 +0000
Message-ID: <524168.patch.67c5d9ba351f@nixpkgs.nixlore.dev>
In-Reply-To: <524168@nixpkgs.nixlore.dev>
References: <524168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524168/commits/67c5d9ba351f12307a686504a78e40919204628c
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vilfo-api-client/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/vilfo-api-client/default.nix b/pkgs/development/python-modules/vilfo-api-client/default.nix
index 0485acdd5274..5c4ac4ebd0f6 100644
--- a/pkgs/development/python-modules/vilfo-api-client/default.nix
+++ b/pkgs/development/python-modules/vilfo-api-client/default.nix
@@ -49,6 +49,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Simple wrapper client for the Vilfo router API";
     homepage = "https://github.com/ManneW/vilfo-api-client-python";
+    changelog = "https://github.com/ManneW/vilfo-api-client-python/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
