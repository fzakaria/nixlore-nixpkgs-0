From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/59] python3Packages.memoization: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:41 +0000
Message-ID: <584769.patch.878a910d88f8@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/878a910d88f84061efc945fbf9b33d335931b084
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/memoization/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/memoization/default.nix b/pkgs/development/python-modules/memoization/default.nix
index 507017128c09..3bd7de290f3c 100644
--- a/pkgs/development/python-modules/memoization/default.nix
+++ b/pkgs/development/python-modules/memoization/default.nix
@@ -14,7 +14,6 @@ buildPythonPackage (finalAttrs: {
   pname = "memoization";
   version = "0.4.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "lonelyenvoy";
