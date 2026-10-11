From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] python3Packages.sweeps: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:58:12 +0000
Message-ID: <572961.patch.9cec18f560f4@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/9cec18f560f4019e668a3ffb49139bde401fb379
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sweeps/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/sweeps/default.nix b/pkgs/development/python-modules/sweeps/default.nix
index 5ceb3e7d2d06..bcd617bb9c8a 100644
--- a/pkgs/development/python-modules/sweeps/default.nix
+++ b/pkgs/development/python-modules/sweeps/default.nix
@@ -25,7 +25,6 @@ buildPythonPackage (finalAttrs: {
   pname = "sweeps";
   version = "0.2.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "wandb";
