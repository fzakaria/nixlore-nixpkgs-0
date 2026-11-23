From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/27] home-assistant-custom-lovelace-modules.material-you-utilities: 2.2.0 -> 2.2.1
Date: Mon, 23 Nov 2026 23:07:55 +0000
Message-ID: <592317.patch.dbfaec799ba6@nixpkgs.nixlore.dev>
In-Reply-To: <592317@nixpkgs.nixlore.dev>
References: <592317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592317/commits/dbfaec799ba6db3a0cb6f1982391bcac6fead269
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Nerwyn/material-you-utilities/compare/2.2.0...2.2.1

Changelog: https://github.com/Nerwyn/material-you-utilities/releases/tag/2.2.1
---
 .../material-you-utilities/package.nix                      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix
index 2f04a2343680..ecc094c13ee5 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "material-you-utilities";
-  version = "2.2.0";
+  version = "2.2.1";
 
   src = fetchFromGitHub {
     owner = "Nerwyn";
     repo = "material-you-utilities";
     tag = version;
-    hash = "sha256-6JCUT3IfZZK8Y8MTKzOnmeaQ1gEFFy0zWmYrghD9tUo=";
+    hash = "sha256-i5N90JXrQzYIZQxZrPL0QO9OraQNeTlo8VG8JbJo2vc=";
   };
 
-  npmDepsHash = "sha256-IEEys3cIfom2XVN2EMhZRfM9XpoN/j+PGB3gwROD8M8=";
+  npmDepsHash = "sha256-48tOXi9cRxXjUbQ+RI5LXvjI4wgE/+wGl3KbfR70+CE=";
 
   installPhase = ''
     runHook preInstall
