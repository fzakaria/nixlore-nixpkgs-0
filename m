From: "Konstantin Alekseev" <konstantin@kotify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python3Packages.playwright: add kalekseev as a maintainer
Date: Mon, 16 Mar 2026 21:58:09 +0000
Message-ID: <500528.patch.7abff0301aa4@nixpkgs.nixlore.dev>
In-Reply-To: <500528@nixpkgs.nixlore.dev>
References: <500528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500528/commits/7abff0301aa4ad5a8d03739d752bf2f489d3cf13
X-GitHub-Login: xesxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/playwright/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
index 6a00e0e55300..968a85782e52 100644
--- a/pkgs/development/python-modules/playwright/default.nix
+++ b/pkgs/development/python-modules/playwright/default.nix
@@ -108,6 +108,7 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [
       techknowlogick
       yrd
+      kalekseev
     ];
     platforms = [
       "x86_64-linux"
