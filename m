From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.audiotools: 3.1.1-unstable-2020-07-29 -> 3.1.1
Date: Sat, 23 Aug 2025 06:01:13 +0000
Message-ID: <436087.patch.6de900833ce5@nixpkgs.nixlore.dev>
In-Reply-To: <436087@nixpkgs.nixlore.dev>
References: <436087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436087/commits/6de900833ce571d9b4197e676af8ffc0748ab95b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/audiotools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/audiotools/default.nix b/pkgs/development/python-modules/audiotools/default.nix
index dcde1697e26b..fabca58642c0 100644
--- a/pkgs/development/python-modules/audiotools/default.nix
+++ b/pkgs/development/python-modules/audiotools/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage {
   pname = "audiotools";
-  version = "3.1.1-unstable-2020-07-29";
+  version = "3.1.1";
   pyproject = true;
 
   build-system = [
