From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/59] flashback: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:13 +0000
Message-ID: <584769.patch.09515c1be6c1@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/09515c1be6c1185910b60a0fcd4c2621a46a6ca7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flashback/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fl/flashback/package.nix b/pkgs/by-name/fl/flashback/package.nix
index ef9ac2a586f0..b5767dfd32f7 100644
--- a/pkgs/by-name/fl/flashback/package.nix
+++ b/pkgs/by-name/fl/flashback/package.nix
@@ -8,7 +8,6 @@
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "flashback";
   version = "2.30.0";
-  __structuredAttrs = true;
   pyproject = true;
 
   src = fetchFromGitHub {
