From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vipsdisp: 3.1.0 -> 4.1.2
Date: Sat, 20 Sep 2025 00:47:24 +0000
Message-ID: <444481.patch.f63102c090ba@nixpkgs.nixlore.dev>
In-Reply-To: <444481@nixpkgs.nixlore.dev>
References: <444481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444481/commits/f63102c090ba4b1fce05c9d106267b6b34e6ab43
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Diff: https://github.com/jcupitt/vipsdisp/compare/refs/tags/v3.1.0...refs/tags/v4.1.2
* Changelog: https://github.com/jcupitt/vipsdisp/blob/v4.1.2/CHANGELOG.md
---
 pkgs/by-name/vi/vipsdisp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vipsdisp/package.nix b/pkgs/by-name/vi/vipsdisp/package.nix
index f7cd36737c27..9a162ed5cc63 100644
--- a/pkgs/by-name/vi/vipsdisp/package.nix
+++ b/pkgs/by-name/vi/vipsdisp/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "vipsdisp";
-  version = "3.1.0";
+  version = "4.1.2";
 
   src = fetchFromGitHub {
     owner = "jcupitt";
     repo = "vipsdisp";
     tag = "v${version}";
-    hash = "sha256-3HciPvem8ySIW/H7d5M71lQV9mBcT6ZlpF3yo8BXsPE=";
+    hash = "sha256-9L8l/afD6phq8T3ReYqQQgD1CztW5gw0MME23Ut/lEE=";
   };
 
   postPatch = ''
