From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] python3Packages.wtforms-htmx-components: remove redundant __structuredAttrs
Date: Fri, 18 Sep 2026 16:53:06 +0000
Message-ID: <564651.patch.e807a7164c9d@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651/commits/e807a7164c9da07d45673e49703af1d7785fd5e0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wtforms-htmx-components/default.nix           | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/wtforms-htmx-components/default.nix b/pkgs/development/python-modules/wtforms-htmx-components/default.nix
index db6d548b5c37..f89ae959207f 100644
--- a/pkgs/development/python-modules/wtforms-htmx-components/default.nix
+++ b/pkgs/development/python-modules/wtforms-htmx-components/default.nix
@@ -17,7 +17,6 @@ buildPythonPackage (finalAttrs: {
   pname = "wtforms-htmx-components";
   version = "0.3.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "yaal-coop";
