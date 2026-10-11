From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python3Packages.swh-scanner: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:58:13 +0000
Message-ID: <572961.patch.359c73a1989a@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/359c73a1989a38ffe18f69cb99c6d88185df8d43
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-scanner/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/swh-scanner/default.nix b/pkgs/development/python-modules/swh-scanner/default.nix
index f5e8ddbdc2fe..9423d307eb10 100644
--- a/pkgs/development/python-modules/swh-scanner/default.nix
+++ b/pkgs/development/python-modules/swh-scanner/default.nix
@@ -34,8 +34,6 @@ buildPythonPackage (finalAttrs: {
   version = "0.8.3";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitLab {
     domain = "gitlab.softwareheritage.org";
     group = "swh";
