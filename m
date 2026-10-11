From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] python3Packages.stream-unzip: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:57:54 +0000
Message-ID: <572961.patch.321166ba0025@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/321166ba002533ab7cdbefcd0e3076442fce8b46
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stream-unzip/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/stream-unzip/default.nix b/pkgs/development/python-modules/stream-unzip/default.nix
index 298313d11d13..212264222aca 100644
--- a/pkgs/development/python-modules/stream-unzip/default.nix
+++ b/pkgs/development/python-modules/stream-unzip/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage (finalAttrs: {
   version = "0.0.101";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "uktrade";
     repo = "stream-unzip";
