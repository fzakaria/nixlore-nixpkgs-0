From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tmdbsimple: 2.9.2-unstable-2025-01-07 -> 2.9.1
Date: Fri, 24 Oct 2025 20:51:55 +0000
Message-ID: <455363.patch.0b7f8f9ea25b@nixpkgs.nixlore.dev>
In-Reply-To: <455363@nixpkgs.nixlore.dev>
References: <455363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455363/commits/0b7f8f9ea25bbc88a19e7975f479caa36a46d76a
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
