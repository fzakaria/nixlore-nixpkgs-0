From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] balena-compose-parser: 1.0.0 -> 1.1.0
Date: Wed, 11 Nov 2026 06:40:52 +0000
Message-ID: <586580.patch.5bba3448345a@nixpkgs.nixlore.dev>
In-Reply-To: <586580@nixpkgs.nixlore.dev>
References: <586580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586580/commits/5bba3448345a4912dd30b065e834ac2f039aaa88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balena-compose-parser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/balena-compose-parser/package.nix b/pkgs/by-name/ba/balena-compose-parser/package.nix
index 08cee041dc5c..28f633801614 100644
--- a/pkgs/by-name/ba/balena-compose-parser/package.nix
+++ b/pkgs/by-name/ba/balena-compose-parser/package.nix
@@ -6,13 +6,13 @@
 buildGoModule rec {
   __structuredAttrs = true;
   pname = "balena-compose-parser";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "balena-io-modules";
     repo = "balena-compose-parser";
     rev = "v${version}";
-    hash = "sha256-1NomfpIDExCaCLaBYvU9sf+gBdf8cW0kjQ4Fid0FNwE=";
+    hash = "sha256-q7zwJRvjZLzweXGavjxflX6PV7vJqc1c+ZFmsKj5iwg=";
   };
 
   modRoot = "lib";
