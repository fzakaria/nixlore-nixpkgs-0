From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencloud-desktop: 3.0.3 -> 4.0.0
Date: Mon, 31 Aug 2026 15:24:30 +0000
Message-ID: <558445.patch.51e4b07b7afc@nixpkgs.nixlore.dev>
In-Reply-To: <558445@nixpkgs.nixlore.dev>
References: <558445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558445/commits/51e4b07b7afc1250b6c56a96ae9bffe0660bb847
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/opencloud-eu/desktop/compare/v3.0.3...v4.0.0

Changelog: https://github.com/opencloud-eu/desktop/releases/tag/v4.0.0
---
 pkgs/by-name/op/opencloud-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opencloud-desktop/package.nix b/pkgs/by-name/op/opencloud-desktop/package.nix
index f0efe95d9d94..a497a4cfc37e 100644
--- a/pkgs/by-name/op/opencloud-desktop/package.nix
+++ b/pkgs/by-name/op/opencloud-desktop/package.nix
@@ -12,12 +12,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencloud-desktop";
-  version = "3.0.3";
+  version = "4.0.0";
   src = fetchFromGitHub {
     owner = "opencloud-eu";
     repo = "desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b6KaWrthL2z/Ep+O7wFIXxjd+H8+sBqZz8nmoQijTQU=";
+    hash = "sha256-f8R/q6oyMpPBW3viWoWZeRVrcHYX46JiNIdvONdaqQQ=";
   };
 
   buildInputs = [
