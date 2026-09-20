From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] klog: fix homepage
Date: Sun, 20 Sep 2026 03:09:17 +0000
Message-ID: <565116.patch.d3c4239d579c@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/d3c4239d579ccc4ab4389c1ebbc6f2371c49acd2
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klog/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kl/klog/package.nix b/pkgs/by-name/kl/klog/package.nix
index f6d13a2b05ad..005b40793cd7 100644
--- a/pkgs/by-name/kl/klog/package.nix
+++ b/pkgs/by-name/kl/klog/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
       KLog provides QSO management, useful QSL management DX-Cluster client, DXCC management,
       ClubLog integration, WSJT-X, DX-Marathon support and much more.
     '';
-    homepage = "https://www.klog.xyz/";
+    homepage = "https://github.com/ea4k/klog";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ pulsation ];
