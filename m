From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tmdbsimple: 2.9.2-unstable-2025-01-07 -> 2.9.1
Date: Mon, 06 Oct 2025 06:45:40 +0000
Message-ID: <449041.patch.5f9e972bf06b@nixpkgs.nixlore.dev>
In-Reply-To: <449041@nixpkgs.nixlore.dev>
References: <449041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449041/commits/5f9e972bf06b941e2cf78d702dc489a99061a242
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tmdbsimple/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tmdbsimple/default.nix b/pkgs/development/python-modules/tmdbsimple/default.nix
index d629e66ac1ce..62bc15089725 100644
--- a/pkgs/development/python-modules/tmdbsimple/default.nix
+++ b/pkgs/development/python-modules/tmdbsimple/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "tmdbsimple";
-  version = "2.9.2-unstable-2025-01-07";
+  version = "2.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
