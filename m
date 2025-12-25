From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.mayim: add changelog to meta
Date: Thu, 25 Dec 2025 01:55:30 +0000
Message-ID: <473981.patch.aff20df14d14@nixpkgs.nixlore.dev>
In-Reply-To: <473981@nixpkgs.nixlore.dev>
References: <473981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473981/commits/aff20df14d1472998e70aad734f137d2e0907793
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mayim/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/mayim/default.nix b/pkgs/development/python-modules/mayim/default.nix
index 269c22b73987..f4206133a07a 100644
--- a/pkgs/development/python-modules/mayim/default.nix
+++ b/pkgs/development/python-modules/mayim/default.nix
@@ -55,6 +55,7 @@ buildPythonPackage rec {
   meta = {
     description = "Asynchronous SQL hydrator";
     homepage = "https://github.com/ahopkins/mayim";
+    changelog = "https://github.com/ahopkins/mayim/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ huyngo ];
   };
