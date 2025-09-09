From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.avidtools: add changelog entry to meta
Date: Tue, 09 Sep 2025 18:02:33 +0000
Message-ID: <441539.patch.b5a8a16f7d11@nixpkgs.nixlore.dev>
In-Reply-To: <441539@nixpkgs.nixlore.dev>
References: <441539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441539/commits/b5a8a16f7d110ad7393c6affa11486cf3ea8d3e0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/avidtools/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/avidtools/default.nix b/pkgs/development/python-modules/avidtools/default.nix
index 0326b2add22d..df5454e11cbd 100644
--- a/pkgs/development/python-modules/avidtools/default.nix
+++ b/pkgs/development/python-modules/avidtools/default.nix
@@ -43,6 +43,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Developer tools for AVID";
     homepage = "https://github.com/avidml/avidtools";
+    changelog = "https://github.com/avidml/avidtools/releases/tag/${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
   };
