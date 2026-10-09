From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.gftools: enable structuredAttrs
Date: Fri, 09 Oct 2026 17:14:50 +0000
Message-ID: <572189.patch.e4642db4b036@nixpkgs.nixlore.dev>
In-Reply-To: <572189@nixpkgs.nixlore.dev>
References: <572189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572189/commits/e4642db4b036e9a2fa7fe3c8e8e4eae5d9527e2a
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gftools/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/gftools/default.nix b/pkgs/development/python-modules/gftools/default.nix
index c96259e94eda..59cda67f516c 100644
--- a/pkgs/development/python-modules/gftools/default.nix
+++ b/pkgs/development/python-modules/gftools/default.nix
@@ -63,6 +63,8 @@ buildPythonPackage rec {
   version = "0.10.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "gftools";
