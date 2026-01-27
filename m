From: "Timon" <me@timon.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphite: 0-unstable-2026-01-06 -> 0-unstable-2026-01-27
Date: Tue, 27 Jan 2026 02:35:55 +0000
Message-ID: <484262.patch.46bd7097b7c3@nixpkgs.nixlore.dev>
In-Reply-To: <484262@nixpkgs.nixlore.dev>
References: <484262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484262/commits/46bd7097b7c3aa9539733d710b4d68ccf0f69fb6
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphite/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gr/graphite/package.nix b/pkgs/by-name/gr/graphite/package.nix
index aec9910cbbc6..3b8474431148 100644
--- a/pkgs/by-name/gr/graphite/package.nix
+++ b/pkgs/by-name/gr/graphite/package.nix
@@ -31,16 +31,16 @@
 }:
 
 let
-  version = "0-unstable-2026-01-06";
-  rev = "e88db022afa0bae62e90ee834cc48eb3f32b6f52";
+  version = "0-unstable-2026-01-27";
+  rev = "84e9d8c192bdf49e88e2aefe422656f8f47b3a6a";
 
-  srcHash = "sha256-orVg/SPBjoBQ6HWcL4OPGT9H/ezRykvGd4CP2uf+6+Y=";
+  srcHash = "sha256-Prqm6/ttmCxH99bqQC26qEyOuC3NlTw0kFADJvA4jbw=";
   shaderHash = "sha256-uc6FU0df5Xqp6YXEwODULhgUjSQvjRFGvdk+uFB7II0=";
-  cargoHash = "sha256-sWVDd8i2gaDpO65tT8XRMvEQ39KNgGLqjM1Zw8QHaDU=";
-  npmHash = "sha256-D8VCNK+Ca3gxO+5wriBn8FszG8/x8n/zM6/MPo9E2j4=";
+  cargoHash = "sha256-QvqvguS3KHJVGZJqpkRRZU7clVTfRJHkv6WygaAHOdM=";
+  npmHash = "sha256-TNoRGR4kWUmY0XDhpjWKudQ5e33gSl72YnXLx96NdLY=";
 
-  brandingRev = "f8b02e68c92f5bbd27626bdd7a51102303b70a40";
-  brandingHash = "sha256-Q/p04xtYjt8nEKEPcWRGjTvP54fAr3cLlEpZn61IGyQ=";
+  brandingRev = "f44aa2f362ae4fed8d634878b817a1d3948a7dcb";
+  brandingHash = "sha256-3w086pZTw6PUlEAYFGkGD8q+EMtuy23YqunxJTxCPLc=";
 
   src = fetchFromGitHub {
     owner = "GraphiteEditor";
