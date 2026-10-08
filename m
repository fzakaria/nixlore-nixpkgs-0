From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] fail2ban: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:03 +0000
Message-ID: <571869.patch.9fdde8499bcf@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/9fdde8499bcf6c29f9bd7a020a5105ba2a21d8ac
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fail2ban/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/fa/fail2ban/package.nix b/pkgs/by-name/fa/fail2ban/package.nix
index a39b9a5662bc..6a06e853ff4f 100644
--- a/pkgs/by-name/fa/fail2ban/package.nix
+++ b/pkgs/by-name/fa/fail2ban/package.nix
@@ -13,8 +13,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   version = "1.1.1";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "fail2ban";
     repo = "fail2ban";
