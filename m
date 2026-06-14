From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.slither-analyzer: enable __structuredAttrs
Date: Sun, 14 Jun 2026 20:46:38 +0000
Message-ID: <531784.patch.db132ebf6478@nixpkgs.nixlore.dev>
In-Reply-To: <531784@nixpkgs.nixlore.dev>
References: <531784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531784/commits/db132ebf64785d5d9e7f5200f7201668a0f5c4b9
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slither-analyzer/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/slither-analyzer/default.nix b/pkgs/development/python-modules/slither-analyzer/default.nix
index db96a75b6915..615a28e71068 100644
--- a/pkgs/development/python-modules/slither-analyzer/default.nix
+++ b/pkgs/development/python-modules/slither-analyzer/default.nix
@@ -39,6 +39,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.11.6";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "crytic";
     repo = "slither";
