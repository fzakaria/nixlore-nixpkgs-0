From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python3Packages.stubserver: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:58:02 +0000
Message-ID: <572961.patch.617a03c2ba3f@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/617a03c2ba3f6c1a2db95b8968eecd5e34b28f1b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stubserver/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/stubserver/default.nix b/pkgs/development/python-modules/stubserver/default.nix
index ad6517ee6edb..cddd0691ec70 100644
--- a/pkgs/development/python-modules/stubserver/default.nix
+++ b/pkgs/development/python-modules/stubserver/default.nix
@@ -10,8 +10,6 @@ buildPythonPackage (finalAttrs: {
   version = "1.1";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     hash = "sha256-j9R7wpvb07FuN5EhIpE7xTSf26AniQZN4iLpxMjNYKA=";
