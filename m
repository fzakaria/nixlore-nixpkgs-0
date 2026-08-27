From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.opensimplex: enable __structuredAttrs
Date: Thu, 27 Aug 2026 21:05:25 +0000
Message-ID: <557165.patch.e27fc2244243@nixpkgs.nixlore.dev>
In-Reply-To: <557165@nixpkgs.nixlore.dev>
References: <557165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557165/commits/e27fc2244243b91def3ecdfd19e3ad5658e9fe1b
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opensimplex/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/opensimplex/default.nix b/pkgs/development/python-modules/opensimplex/default.nix
index 51aa61ab6e7e..0904cd86f83e 100644
--- a/pkgs/development/python-modules/opensimplex/default.nix
+++ b/pkgs/development/python-modules/opensimplex/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.4.5.1";
   format = "setuptools";
 
+  __structuredAttrs = true;
+
   src = fetchFromForgejo {
     domain = "code.larus.se";
     owner = "lmas";
