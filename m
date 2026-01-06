From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] androguard: remove networkx optional dependencies
Date: Tue, 06 Jan 2026 17:20:40 +0000
Message-ID: <477498.patch.82476b5ff58b@nixpkgs.nixlore.dev>
In-Reply-To: <477498@nixpkgs.nixlore.dev>
References: <477498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477498/commits/82476b5ff58bbfd9a1032c3d361415b29c6a6065
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/androguard/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/androguard/default.nix b/pkgs/development/python-modules/androguard/default.nix
index 72e71b9247b8..29b1913e45e2 100644
--- a/pkgs/development/python-modules/androguard/default.nix
+++ b/pkgs/development/python-modules/androguard/default.nix
@@ -70,8 +70,6 @@ buildPythonPackage rec {
     pygments
     pyyaml
   ]
-  ++ networkx.optional-dependencies.default
-  ++ networkx.optional-dependencies.extra
   ++ lib.optionals withGui [
     pyqt5
   ];
