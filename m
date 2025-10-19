From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbox_4_4: 4.4.2 -> 4.4.6
Date: Sun, 19 Oct 2025 12:34:38 +0000
Message-ID: <453521.patch.4d47f25be4db@nixpkgs.nixlore.dev>
In-Reply-To: <453521@nixpkgs.nixlore.dev>
References: <453521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453521/commits/4d47f25be4dbafd42a61afe71f778794f87a0371
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
  - https://github.com/netbox-community/netbox/releases/tag/v4.4.3
  - https://github.com/netbox-community/netbox/releases/tag/v4.4.4
  - https://github.com/netbox-community/netbox/releases/tag/v4.4.5
  - https://github.com/netbox-community/netbox/releases/tag/v4.4.6

Full changelog: https://github.com/netbox-community/netbox/compare/v4.4.2...v4.4.6
---
 pkgs/by-name/ne/netbox_4_4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_4/package.nix b/pkgs/by-name/ne/netbox_4_4/package.nix
index cd59bfeae268..4653e670577b 100644
--- a/pkgs/by-name/ne/netbox_4_4/package.nix
+++ b/pkgs/by-name/ne/netbox_4_4/package.nix
@@ -16,14 +16,14 @@ let
 in
 py.pkgs.buildPythonApplication rec {
   pname = "netbox";
-  version = "4.4.2";
+  version = "4.4.6";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "netbox-community";
     repo = "netbox";
     tag = "v${version}";
-    hash = "sha256-1POwxp7BTCZo7JlGrLVGNzBGCplmhZ0Y6wujunIVGsA=";
+    hash = "sha256-i/S9/WR+GKo7wb9t23nYYERf9F6DPsSOTef3tvfFENk=";
   };
 
   patches = [
