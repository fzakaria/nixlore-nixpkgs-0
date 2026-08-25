From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yanic: Enable strictDeps and __structuredAttrs
Date: Tue, 25 Aug 2026 19:59:56 +0000
Message-ID: <556515.patch.ce975198fb05@nixpkgs.nixlore.dev>
In-Reply-To: <556515@nixpkgs.nixlore.dev>
References: <556515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556515/commits/ce975198fb0554e1938b1894065b32530942395d
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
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
