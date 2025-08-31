From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghunt: 2.3.3 -> 2.2.0
Date: Sun, 31 Aug 2025 22:47:35 +0000
Message-ID: <439019.patch.a91d7f8266d4@nixpkgs.nixlore.dev>
In-Reply-To: <439019@nixpkgs.nixlore.dev>
References: <439019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439019/commits/a91d7f8266d4f26b174fe2bc29c8c1d0d08e1e26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghunt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gh/ghunt/package.nix b/pkgs/by-name/gh/ghunt/package.nix
index 0d2eb24d1b92..7d6c01d462ad 100644
--- a/pkgs/by-name/gh/ghunt/package.nix
+++ b/pkgs/by-name/gh/ghunt/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "ghunt";
-  version = "2.3.3";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
