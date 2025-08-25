From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asteroid-filterbanks: 0.4.0-unstable-2024-12-02 -> 0.4.0
Date: Mon, 25 Aug 2025 08:33:15 +0000
Message-ID: <436720.patch.c3e64a12248d@nixpkgs.nixlore.dev>
In-Reply-To: <436720@nixpkgs.nixlore.dev>
References: <436720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436720/commits/c3e64a12248de2b98aa847bb9b25f3ca5933d5b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/asteroid-filterbanks/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/asteroid-filterbanks/default.nix b/pkgs/development/python-modules/asteroid-filterbanks/default.nix
index bb956ea8e7c4..5ecfc746f50c 100644
--- a/pkgs/development/python-modules/asteroid-filterbanks/default.nix
+++ b/pkgs/development/python-modules/asteroid-filterbanks/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage {
   pname = "asteroid-filterbanks";
-  version = "0.4.0-unstable-2024-12-02";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
