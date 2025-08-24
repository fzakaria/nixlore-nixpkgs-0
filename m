From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.proxmoxer: 2.2.0-unstable-2025-02-18 -> 2.3.0
Date: Sun, 24 Aug 2025 05:03:39 +0000
Message-ID: <436364.patch.12b6c07ab02c@nixpkgs.nixlore.dev>
In-Reply-To: <436364@nixpkgs.nixlore.dev>
References: <436364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436364/commits/12b6c07ab02c66ffef26bbc1ad6c72fd74da5245
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
