From: "Lyna" <git@blooym.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xivlauncher: add blooym as maintainer
Date: Fri, 10 Apr 2026 17:08:36 +0000
Message-ID: <508683.patch.2e0aa410091a@nixpkgs.nixlore.dev>
In-Reply-To: <508683@nixpkgs.nixlore.dev>
References: <508683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508683/commits/2e0aa410091aba0831bf249717635530a24ddc5d
X-GitHub-Login: Blooym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xivlauncher/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xi/xivlauncher/package.nix b/pkgs/by-name/xi/xivlauncher/package.nix
index 4219e059aab8..bb32e4cec01f 100644
--- a/pkgs/by-name/xi/xivlauncher/package.nix
+++ b/pkgs/by-name/xi/xivlauncher/package.nix
@@ -116,6 +116,7 @@ buildDotnetModule rec {
     homepage = "https://github.com/goatcorp/XIVLauncher.Core";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [
+      blooym
       keysmashes
       witchof0x20
     ];
