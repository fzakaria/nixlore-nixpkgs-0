From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] python3Packages.tf-playwright-stealth: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:58:40 +0000
Message-ID: <572961.patch.dfb67cf3083f@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/dfb67cf3083f195060d4484e7674e140b81a31dd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tf-playwright-stealth/default.nix            | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/tf-playwright-stealth/default.nix b/pkgs/development/python-modules/tf-playwright-stealth/default.nix
index 3da1803b3b0b..3ef5de004a6b 100644
--- a/pkgs/development/python-modules/tf-playwright-stealth/default.nix
+++ b/pkgs/development/python-modules/tf-playwright-stealth/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage (finalAttrs: {
   version = "1.2.2-unstable-2026-06-30";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "tinyfish-io";
     repo = "tf-playwright-stealth";
