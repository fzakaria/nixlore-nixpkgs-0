From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lunatone-rest-api-client: 0.5.3 -> 0.5.7
Date: Tue, 11 Nov 2025 21:53:05 +0000
Message-ID: <460778.patch.f1da8b16f4d8@nixpkgs.nixlore.dev>
In-Reply-To: <460778@nixpkgs.nixlore.dev>
References: <460778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460778/commits/f1da8b16f4d8374fb32b4c8506a3cc40533ad51a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/lunatone-public/lunatone-rest-api-client/-/compare/v0.5.3...0.5.7

Changelog: https://gitlab.com/lunatone-public/lunatone-rest-api-client/-/blob/v0.5.7/CHANGELOG.md
---
 .../python-modules/lunatone-rest-api-client/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lunatone-rest-api-client/default.nix b/pkgs/development/python-modules/lunatone-rest-api-client/default.nix
index f80d2d7a20a0..770f267768d6 100644
--- a/pkgs/development/python-modules/lunatone-rest-api-client/default.nix
+++ b/pkgs/development/python-modules/lunatone-rest-api-client/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "lunatone-rest-api-client";
-  version = "0.5.3";
+  version = "0.5.7";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "lunatone-public";
     repo = "lunatone-rest-api-client";
     tag = "v${version}";
-    hash = "sha256-pxoD4EAyBmNmTXrhXa+zpnkwrsC+9mervbXzgptSFVo=";
+    hash = "sha256-uWve5TMBwav3FdEoPBGS2x6h+2pIIRn6dd8BwRU1Kxo=";
   };
 
   build-system = [ hatchling ];
