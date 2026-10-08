From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] ghcherry: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:08 +0000
Message-ID: <571869.patch.8e6caaa93844@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/8e6caaa9384471b045d976a1f320a34b6e89ce64
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghcherry/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gh/ghcherry/package.nix b/pkgs/by-name/gh/ghcherry/package.nix
index ff15b24f600d..60054d85a586 100644
--- a/pkgs/by-name/gh/ghcherry/package.nix
+++ b/pkgs/by-name/gh/ghcherry/package.nix
@@ -7,7 +7,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ghcherry";
   version = "1.6.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "PerchunPak";
