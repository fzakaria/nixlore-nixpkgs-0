From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.envisage: 7.0.4-unstable-2026-07-07 -> 7.0.4
Date: Sun, 02 Aug 2026 00:08:20 +0000
Message-ID: <548267.patch.c89e8075dde6@nixpkgs.nixlore.dev>
In-Reply-To: <548267@nixpkgs.nixlore.dev>
References: <548267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548267/commits/c89e8075dde6c8c4b694a4924e0685e36fcc39a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/envisage/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/envisage/default.nix b/pkgs/development/python-modules/envisage/default.nix
index 600f57697931..8fb0d33c90c5 100644
--- a/pkgs/development/python-modules/envisage/default.nix
+++ b/pkgs/development/python-modules/envisage/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage {
   pname = "envisage";
-  version = "7.0.4-unstable-2026-07-07";
+  version = "7.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
