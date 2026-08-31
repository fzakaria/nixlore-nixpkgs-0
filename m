From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yanic: Enable strictDeps and __structuredAttrs
Date: Mon, 31 Aug 2026 18:00:33 +0000
Message-ID: <558487.patch.1b019f4b2262@nixpkgs.nixlore.dev>
In-Reply-To: <558487@nixpkgs.nixlore.dev>
References: <558487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558487/commits/1b019f4b2262464fc791ca76b70e3ca22b874ff6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit ce975198fb0554e1938b1894065b32530942395d)
---
 pkgs/by-name/ya/yanic/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ya/yanic/package.nix b/pkgs/by-name/ya/yanic/package.nix
index be5b1889afce..fcbb542f680a 100644
--- a/pkgs/by-name/ya/yanic/package.nix
+++ b/pkgs/by-name/ya/yanic/package.nix
@@ -10,6 +10,9 @@ buildGoModule (finalAttrs: {
   pname = "yanic";
   version = "1.9.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromCodeberg {
     owner = "FreifunkBremen";
     repo = "yanic";
