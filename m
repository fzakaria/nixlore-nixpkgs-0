From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] balena-compose-parser: 1.1.0 -> 1.4.0
Date: Mon, 23 Nov 2026 08:52:50 +0000
Message-ID: <592025.patch.86726095ef4a@nixpkgs.nixlore.dev>
In-Reply-To: <592025@nixpkgs.nixlore.dev>
References: <592025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592025/commits/86726095ef4a7e474259773eb569b33ef71d8265
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balena-compose-parser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/balena-compose-parser/package.nix b/pkgs/by-name/ba/balena-compose-parser/package.nix
index 28f633801614..d3f90a09b138 100644
--- a/pkgs/by-name/ba/balena-compose-parser/package.nix
+++ b/pkgs/by-name/ba/balena-compose-parser/package.nix
@@ -6,13 +6,13 @@
 buildGoModule rec {
   __structuredAttrs = true;
   pname = "balena-compose-parser";
-  version = "1.1.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "balena-io-modules";
     repo = "balena-compose-parser";
     rev = "v${version}";
-    hash = "sha256-q7zwJRvjZLzweXGavjxflX6PV7vJqc1c+ZFmsKj5iwg=";
+    hash = "sha256-q9tczFp026h5o+p2TomApdY8A7XLXoxoYiskxCj79qE=";
   };
 
   modRoot = "lib";
