From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.proxmoxer: 2.2.0-unstable-2025-02-18 -> 2.3.0
Date: Fri, 06 Mar 2026 18:10:32 +0000
Message-ID: <497302.patch.3dee50bc05e1@nixpkgs.nixlore.dev>
In-Reply-To: <497302@nixpkgs.nixlore.dev>
References: <497302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497302/commits/3dee50bc05e10365d5b081b6579e227d4b4f4048
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/proxmoxer/proxmoxer/compare/cf1bcde696537c74ef00d8e71fb86735fb4c2c79...cf1bcde696537c74ef00d8e71fb86735fb4c2c79

Changelog: https://github.com/proxmoxer/proxmoxer/releases/tag/2.3.0
---
 pkgs/development/python-modules/proxmoxer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/proxmoxer/default.nix b/pkgs/development/python-modules/proxmoxer/default.nix
index e3c4018f5561..a18670d33498 100644
--- a/pkgs/development/python-modules/proxmoxer/default.nix
+++ b/pkgs/development/python-modules/proxmoxer/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "proxmoxer";
-  version = "2.2.0-unstable-2025-02-18";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
