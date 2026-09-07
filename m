From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libresidfp: 1.2.1 -> 1.2.2
Date: Mon, 07 Sep 2026 23:12:41 +0000
Message-ID: <561079.patch.670fb3b56952@nixpkgs.nixlore.dev>
In-Reply-To: <561079@nixpkgs.nixlore.dev>
References: <561079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561079/commits/670fb3b569524723cd8a52c69f0d7e0a99490cc2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libresidfp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libresidfp/package.nix b/pkgs/by-name/li/libresidfp/package.nix
index 4cb8cefe14a9..b507d0acc427 100644
--- a/pkgs/by-name/li/libresidfp/package.nix
+++ b/pkgs/by-name/li/libresidfp/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libresidfp";
-  version = "1.2.1";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "libsidplayfp";
     repo = "libresidfp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0XxQtXRHHEW7DNPKFu345ffiwo949uIDeL2oj2f8+jY=";
+    hash = "sha256-X0T2XlhVge1iM5vic4de7QtEJnCiqGQfFrL8YexDj0M=";
   };
 
   strictDeps = true;
