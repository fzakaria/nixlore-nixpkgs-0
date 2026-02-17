From: "V3RM1N" <mail@v3rm1n.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stoat-desktop: drop heyimnova, magistau
Date: Tue, 17 Feb 2026 08:46:48 +0000
Message-ID: <491328.patch.96c38b6fb717@nixpkgs.nixlore.dev>
In-Reply-To: <491328@nixpkgs.nixlore.dev>
References: <491328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491328/commits/96c38b6fb717f7f930c1f1dfb1f6de248f67bf44
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stoat-desktop/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/st/stoat-desktop/package.nix b/pkgs/by-name/st/stoat-desktop/package.nix
index 7fafd0cf3132..5c7004c39c73 100644
--- a/pkgs/by-name/st/stoat-desktop/package.nix
+++ b/pkgs/by-name/st/stoat-desktop/package.nix
@@ -88,8 +88,6 @@ stdenvNoCC.mkDerivation rec {
     changelog = "https://github.com/stoatchat/for-desktop/releases/tag/v${version}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
-      heyimnova
-      magistau
       v3rm1n0
     ];
     platforms = lib.platforms.linux;
