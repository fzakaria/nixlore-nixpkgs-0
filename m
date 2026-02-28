From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-lovelace-modules.scheduler-card: fix license
Date: Sat, 28 Feb 2026 23:44:42 +0000
Message-ID: <495356.patch.bfdb4b90a610@nixpkgs.nixlore.dev>
In-Reply-To: <495356@nixpkgs.nixlore.dev>
References: <495356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495356/commits/bfdb4b90a61005bf38e70229fbc6186c275c0b0e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/scheduler-card/package.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/scheduler-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/scheduler-card/package.nix
index 47a362f0979f..82ea041a691d 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/scheduler-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/scheduler-card/package.nix
@@ -39,6 +39,6 @@ buildNpmPackage rec {
     homepage = "https://github.com/nielsfaber/scheduler-card";
     changelog = "https://github.com/nielsfaber/scheduler-card/releases/tag/v${version}";
     maintainers = with maintainers; [ SuperSandro2000 ];
-    license = licenses.isc;
+    license = licenses.gpl3Plus;
   };
 }
