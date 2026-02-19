From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/50] python3Packages.scipy: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 21:40:38 +0000
Message-ID: <492257.patch.7b2539b5ab93@nixpkgs.nixlore.dev>
In-Reply-To: <492257@nixpkgs.nixlore.dev>
References: <492257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492257/commits/7b2539b5ab93d1e982b7b9faa77326f2a442e52a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 3bbd316e8178..1673a33becc2 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -243,7 +243,7 @@ buildPythonPackage (finalAttrs: {
     };
   };
 
-  SCIPY_USE_G77_ABI_WRAPPER = 1;
+  env.SCIPY_USE_G77_ABI_WRAPPER = 1;
 
   meta = {
     changelog = "https://github.com/scipy/scipy/releases/tag/v${finalAttrs.version}";
