From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.assertpy: use SRI hash format
Date: Wed, 03 Jun 2026 14:53:00 +0000
Message-ID: <527597.patch.e25bf712f95b@nixpkgs.nixlore.dev>
In-Reply-To: <527597@nixpkgs.nixlore.dev>
References: <527597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527597/commits/e25bf712f95be9ae10bfe8d59e82145b9c03374b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/assertpy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/assertpy/default.nix b/pkgs/development/python-modules/assertpy/default.nix
index c884de4f1d3e..36c97919aea0 100644
--- a/pkgs/development/python-modules/assertpy/default.nix
+++ b/pkgs/development/python-modules/assertpy/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage (finalAttrs: {
     owner = "assertpy";
     repo = "assertpy";
     tag = finalAttrs.version;
-    sha256 = "0hnfh45cmqyp7zasrllwf8gbq3mazqlhhk0sq1iqlh6fig0yfq2f";
+    hash = "sha256-TmDnwYvOQIpjwBpMCCn+qg68HnKc0qzVP9fjygqBzkI=";
   };
 
   build-system = [ setuptools ];
