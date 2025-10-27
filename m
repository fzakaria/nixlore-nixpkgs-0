From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.idna: add dotlambda to maintainers
Date: Mon, 27 Oct 2025 17:07:05 +0000
Message-ID: <456252.patch.ad9968c5ed43@nixpkgs.nixlore.dev>
In-Reply-To: <456252@nixpkgs.nixlore.dev>
References: <456252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456252/commits/ad9968c5ed434053e1338745b6f9df5cfe86190e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/idna/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/idna/default.nix b/pkgs/development/python-modules/idna/default.nix
index 362e3c319f3a..aefe7334db73 100644
--- a/pkgs/development/python-modules/idna/default.nix
+++ b/pkgs/development/python-modules/idna/default.nix
@@ -29,5 +29,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/kjd/idna/releases/tag/${src.tag}";
     description = "Internationalized Domain Names in Applications (IDNA)";
     license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.dotlambda ];
   };
 }
