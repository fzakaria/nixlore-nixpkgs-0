From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] azimuth: add philocalyst as maintainer
Date: Tue, 02 Jun 2026 18:17:07 +0000
Message-ID: <527242.patch.8650dbb8d6dc@nixpkgs.nixlore.dev>
In-Reply-To: <527242@nixpkgs.nixlore.dev>
References: <527242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527242/commits/8650dbb8d6dc992aba662e941c950e8025690887
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azimuth/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/az/azimuth/package.nix b/pkgs/by-name/az/azimuth/package.nix
index 6b879b2ca726..4215dc7b9993 100644
--- a/pkgs/by-name/az/azimuth/package.nix
+++ b/pkgs/by-name/az/azimuth/package.nix
@@ -96,7 +96,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://mdsteele.games/azimuth/";
     changelog = "https://github.com/mdsteele/azimuth/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ marius851000 ];
+    maintainers = with lib.maintainers; [
+      philocalyst
+      marius851000
+    ];
     mainProgram = "azimuth";
     platforms = lib.platforms.unix;
   };
