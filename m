From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] entangled: remove redundant __structuredAttrs
Date: Fri, 18 Sep 2026 16:52:51 +0000
Message-ID: <564651.patch.29128279f6bc@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651/commits/29128279f6bcc77425e5a3c0f891f34d2dada459
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/entangled/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/en/entangled/package.nix b/pkgs/by-name/en/entangled/package.nix
index a13a89e24f1f..a8d59f8c1e61 100644
--- a/pkgs/by-name/en/entangled/package.nix
+++ b/pkgs/by-name/en/entangled/package.nix
@@ -9,7 +9,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "entangled";
   version = "2.4.3";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "entangled";
