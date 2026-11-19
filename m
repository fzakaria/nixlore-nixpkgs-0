From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flightcore: limit to linux
Date: Thu, 19 Nov 2026 08:26:42 +0000
Message-ID: <590278.patch.0721c1ae9355@nixpkgs.nixlore.dev>
In-Reply-To: <590278@nixpkgs.nixlore.dev>
References: <590278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590278/commits/0721c1ae93557afdb1f277e1db326a9363f70abf
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fl/flightcore/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flightcore/package.nix b/pkgs/by-name/fl/flightcore/package.nix
index 51783604e22d..27742e69c691 100644
--- a/pkgs/by-name/fl/flightcore/package.nix
+++ b/pkgs/by-name/fl/flightcore/package.nix
@@ -115,6 +115,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ username-generic ];
     mainProgram = "flightcore";
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.linux;
   };
 })
