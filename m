From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spectral-cube: 0.6.6-unstable-2025-06-11 -> 0.6.6
Date: Mon, 15 Sep 2025 08:48:12 +0000
Message-ID: <443096.patch.f8382a0b976e@nixpkgs.nixlore.dev>
In-Reply-To: <443096@nixpkgs.nixlore.dev>
References: <443096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443096/commits/f8382a0b976e40432b8295ccc47c25250cc7a3ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spectral-cube/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/spectral-cube/default.nix b/pkgs/development/python-modules/spectral-cube/default.nix
index e1ea25db65bc..20919809a115 100644
--- a/pkgs/development/python-modules/spectral-cube/default.nix
+++ b/pkgs/development/python-modules/spectral-cube/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage rec {
   pname = "spectral-cube";
-  version = "0.6.6-unstable-2025-06-11";
+  version = "0.6.6";
   pyproject = true;
 
   src = fetchFromGitHub {
