From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] python3Packages.stackit-core: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:57:39 +0000
Message-ID: <572961.patch.39652b5a0004@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/39652b5a000487e16b84bd63c56b52951ada6940
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stackit-core/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/stackit-core/default.nix b/pkgs/development/python-modules/stackit-core/default.nix
index dd96421b46a1..5d9ba6ab0084 100644
--- a/pkgs/development/python-modules/stackit-core/default.nix
+++ b/pkgs/development/python-modules/stackit-core/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage (finalAttrs: {
   version = "0.3.1";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchPypi {
     pname = "stackit_core";
     inherit (finalAttrs) version;
