From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pybase62: fix hash
Date: Mon, 29 Jun 2026 07:30:00 +0000
Message-ID: <536560.patch.23c43fd69dab@nixpkgs.nixlore.dev>
In-Reply-To: <536560@nixpkgs.nixlore.dev>
References: <536560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536560/commits/23c43fd69dab28dfd62f54af3bfe977bfc199bc0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybase62/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pybase62/default.nix b/pkgs/development/python-modules/pybase62/default.nix
index 3b9cc45ed37b..6971f9e39c70 100644
--- a/pkgs/development/python-modules/pybase62/default.nix
+++ b/pkgs/development/python-modules/pybase62/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
     owner = "suminb";
     repo = "base62";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/H16MT3mKCdXItoeOn1LWTHlgWmtwJdQHUaCp18eMz0=";
+    hash = "sha256-7N/SGJAVwJOy1ObijA2s9XMrqMMb2SUMJaN72ITUrOM=";
   };
 
   build-system = [ setuptools ];
