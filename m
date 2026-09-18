From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] python3Packages.safelz4: remove redundant __structuredAttrs
Date: Fri, 18 Sep 2026 16:53:05 +0000
Message-ID: <564651.patch.58c7f9475fa8@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651/commits/58c7f9475fa801941b58795a7003d0a8c69efd5c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/safelz4/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/safelz4/default.nix b/pkgs/development/python-modules/safelz4/default.nix
index 61f54bf41952..78e649db750c 100644
--- a/pkgs/development/python-modules/safelz4/default.nix
+++ b/pkgs/development/python-modules/safelz4/default.nix
@@ -15,7 +15,6 @@ buildPythonPackage (finalAttrs: {
   pname = "safelz4";
   version = "0.2.1";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "LVivona";
