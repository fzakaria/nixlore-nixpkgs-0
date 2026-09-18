From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] sigwood: remove redundant __structuredAttrs
Date: Fri, 18 Sep 2026 16:52:56 +0000
Message-ID: <564651.patch.f64b867426a7@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651/commits/f64b867426a71dc73da310ac063a3a2335cfd04b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sigwood/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/si/sigwood/package.nix b/pkgs/by-name/si/sigwood/package.nix
index 72be9b011641..11c499885cc7 100644
--- a/pkgs/by-name/si/sigwood/package.nix
+++ b/pkgs/by-name/si/sigwood/package.nix
@@ -11,8 +11,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "1.2.0";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "helixmap";
     repo = "sigwood";
