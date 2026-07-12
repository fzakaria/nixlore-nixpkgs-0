From: "Hugo Reeves" <hugo@hugoreeves.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pi-coding-agent: add hugoreeves as maintainer
Date: Sun, 12 Jul 2026 04:28:52 +0000
Message-ID: <540946.patch.61ee17429572@nixpkgs.nixlore.dev>
In-Reply-To: <540946@nixpkgs.nixlore.dev>
References: <540946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540946/commits/61ee17429572c4ff0a6bb3e5e5b2c49f6516b3e5
X-GitHub-Login: HugoReeves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi coding agent (gpt-5.5)
---
 pkgs/by-name/pi/pi-coding-agent/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
index f103318e24d8..f02a90ef5c48 100644
--- a/pkgs/by-name/pi/pi-coding-agent/package.nix
+++ b/pkgs/by-name/pi/pi-coding-agent/package.nix
@@ -104,7 +104,10 @@ buildNpmPackage (finalAttrs: {
     downloadPage = "https://www.npmjs.com/package/@earendil-works/pi-coding-agent";
     changelog = "https://github.com/earendil-works/pi/blob/main/packages/coding-agent/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ munksgaard ];
+    maintainers = with lib.maintainers; [
+      hugoreeves
+      munksgaard
+    ];
     mainProgram = "pi";
   };
 })
