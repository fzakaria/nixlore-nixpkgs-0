From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyrate-limiter: 4.5.1 -> 4.6.0
Date: Mon, 30 Nov 2026 19:38:33 +0000
Message-ID: <595751.patch.fb83e7bdb72c@nixpkgs.nixlore.dev>
In-Reply-To: <595751@nixpkgs.nixlore.dev>
References: <595751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595751/commits/fb83e7bdb72c2909cdc72d642078314f80de07de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyrate-limiter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyrate-limiter/default.nix b/pkgs/development/python-modules/pyrate-limiter/default.nix
index e0126f151527..5e27079b6152 100644
--- a/pkgs/development/python-modules/pyrate-limiter/default.nix
+++ b/pkgs/development/python-modules/pyrate-limiter/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyrate-limiter";
-  version = "4.5.1";
+  version = "4.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vutran1710";
     repo = "PyrateLimiter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IpiRocGjVAPsoNUcpRYqFKm1amtp9ysH1V846a0/nLk=";
+    hash = "sha256-QMPa8voqdf41nNMFd3FJv1E+AD3cuvsGHzYtcBKu6Zc=";
   };
 
   build-system = [
