From: "Julie B." <no-reply@bbjubjub.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pydantic-yaml: add maintainer
Date: Fri, 05 Dec 2025 13:45:27 +0000
Message-ID: <468105.patch.60026f7e8833@nixpkgs.nixlore.dev>
In-Reply-To: <468105@nixpkgs.nixlore.dev>
References: <468105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468105/commits/60026f7e88335d81dccc18c0ee15423ee776b845
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydantic-yaml/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pydantic-yaml/default.nix b/pkgs/development/python-modules/pydantic-yaml/default.nix
index 1f92908e4ee3..70c4c9290ec4 100644
--- a/pkgs/development/python-modules/pydantic-yaml/default.nix
+++ b/pkgs/development/python-modules/pydantic-yaml/default.nix
@@ -50,6 +50,7 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       adhityaravi
+      bbjubjub
       bepri
       dstathis
     ];
