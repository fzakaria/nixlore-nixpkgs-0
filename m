From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.asyncio-throttle: use SRI hash format
Date: Wed, 03 Jun 2026 14:55:42 +0000
Message-ID: <527601.patch.09c40f1c9858@nixpkgs.nixlore.dev>
In-Reply-To: <527601@nixpkgs.nixlore.dev>
References: <527601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527601/commits/09c40f1c98588aa66900e5c10dcb7b4e08120b8e
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asyncio-throttle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/asyncio-throttle/default.nix b/pkgs/development/python-modules/asyncio-throttle/default.nix
index 8c7627a76e2d..ca456b9eb6ee 100644
--- a/pkgs/development/python-modules/asyncio-throttle/default.nix
+++ b/pkgs/development/python-modules/asyncio-throttle/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
     owner = "hallazzang";
     repo = "asyncio-throttle";
     tag = "v${finalAttrs.version}";
-    sha256 = "1hsjcymdcm0hf4l68scf9n8j7ba89azgh96xhxrnyvwxfs5acnmv";
+    hash = "sha256-u1qminadb29zh90k+L5KSK0jkU2OaWQocRBU1qpnUsM=";
   };
 
   build-system = [ setuptools ];
