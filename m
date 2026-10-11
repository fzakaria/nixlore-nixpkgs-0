From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python3Packages.tlmviewer: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:58:50 +0000
Message-ID: <572961.patch.92ac8379782a@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/92ac8379782a338139efe1fabdb2b9b52541861d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tlmviewer/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/tlmviewer/default.nix b/pkgs/development/python-modules/tlmviewer/default.nix
index 26235d5d31fc..8b088ec52677 100644
--- a/pkgs/development/python-modules/tlmviewer/default.nix
+++ b/pkgs/development/python-modules/tlmviewer/default.nix
@@ -13,7 +13,6 @@
 buildPythonPackage (finalAttrs: {
   pname = "tlmviewer";
   pyproject = true;
-  __structuredAttrs = true;
 
   inherit (torchlensmaker)
     version
