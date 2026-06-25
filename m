From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.dpcontracts: enable __structuredAttrs
Date: Thu, 25 Jun 2026 12:34:43 +0000
Message-ID: <535264.patch.e5228f3b4bc7@nixpkgs.nixlore.dev>
In-Reply-To: <535264@nixpkgs.nixlore.dev>
References: <535264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535264/commits/e5228f3b4bc79fea354e759217f9f6369d7a78ab
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dpcontracts/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/dpcontracts/default.nix b/pkgs/development/python-modules/dpcontracts/default.nix
index 1917a264a114..33ee4cff9675 100644
--- a/pkgs/development/python-modules/dpcontracts/default.nix
+++ b/pkgs/development/python-modules/dpcontracts/default.nix
@@ -9,6 +9,8 @@ buildPythonPackage {
   version = "unstable-2018-11-20";
   format = "setuptools";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "deadpixi";
     repo = "contracts";
