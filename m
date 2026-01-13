From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] roman: add sigmanificient as maintainer
Date: Tue, 13 Jan 2026 01:13:37 +0000
Message-ID: <479541.patch.a06119a84ad0@nixpkgs.nixlore.dev>
In-Reply-To: <479541@nixpkgs.nixlore.dev>
References: <479541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479541/commits/a06119a84ad0d5fde84a5896959ca5d3ed9be3e8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/roman/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/roman/default.nix b/pkgs/development/python-modules/roman/default.nix
index b5f0a2ce1615..ccda094ade4c 100644
--- a/pkgs/development/python-modules/roman/default.nix
+++ b/pkgs/development/python-modules/roman/default.nix
@@ -31,6 +31,7 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/zopefoundation/roman/blob/${finalAttrs.version}/CHANGES.rst";
     homepage = "https://pypi.python.org/pypi/roman";
     license = lib.licenses.psfl;
+    maintainers = with lib.maintainers; [ sigmanificient ];
     mainProgram = "roman";
   };
 })
