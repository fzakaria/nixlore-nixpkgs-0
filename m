From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ietf-cli: set pname
Date: Sun, 01 Feb 2026 00:47:18 +0000
Message-ID: <485780.patch.62f1f525d2e8@nixpkgs.nixlore.dev>
In-Reply-To: <485780@nixpkgs.nixlore.dev>
References: <485780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485780/commits/62f1f525d2e8f13b25659133e9aa1559eae8dca0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ie/ietf-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ie/ietf-cli/package.nix b/pkgs/by-name/ie/ietf-cli/package.nix
index 6ba05bb2bd4a..61fea9910474 100644
--- a/pkgs/by-name/ie/ietf-cli/package.nix
+++ b/pkgs/by-name/ie/ietf-cli/package.nix
@@ -6,7 +6,7 @@
   nix-update-script,
 }:
 python3.pkgs.buildPythonApplication rec {
-  name = "ietf-cli";
+  pname = "ietf-cli";
   version = "1.29";
   pyproject = false;
 
