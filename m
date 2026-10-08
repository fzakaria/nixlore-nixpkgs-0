From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lomond: 0.3.3 -> 0.3.4
Date: Thu, 08 Oct 2026 23:12:08 +0000
Message-ID: <571915.patch.0eec2f13eac5@nixpkgs.nixlore.dev>
In-Reply-To: <571915@nixpkgs.nixlore.dev>
References: <571915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571915/commits/0eec2f13eac575f6b10faad544d8a58a4acae68f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lomond/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/lomond/default.nix b/pkgs/development/python-modules/lomond/default.nix
index f5be74561e70..323150481437 100644
--- a/pkgs/development/python-modules/lomond/default.nix
+++ b/pkgs/development/python-modules/lomond/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "lomond";
-  version = "0.3.3";
+  version = "0.3.4";
   format = "setuptools";
 
   src = fetchFromGitHub {
