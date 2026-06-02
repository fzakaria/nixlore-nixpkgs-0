From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] system-syzygy: added philocalyst to maintainers
Date: Tue, 02 Jun 2026 18:19:39 +0000
Message-ID: <527244.patch.feee1a40bb83@nixpkgs.nixlore.dev>
In-Reply-To: <527244@nixpkgs.nixlore.dev>
References: <527244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527244/commits/feee1a40bb83bf9e675b2d59fbac1949bd02a0d7
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/system-syzygy/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/system-syzygy/package.nix b/pkgs/by-name/sy/system-syzygy/package.nix
index 3d2d93a8099b..4af7647f6239 100644
--- a/pkgs/by-name/sy/system-syzygy/package.nix
+++ b/pkgs/by-name/sy/system-syzygy/package.nix
@@ -93,7 +93,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://mdsteele.games/syzygy";
     changelog = "https://github.com/mdsteele/syzygy/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.marius851000 ];
+    maintainers = with lib.maintainers; [
+      marius851000
+      philocalyst
+    ];
     platforms = lib.platforms.unix;
   };
 })
