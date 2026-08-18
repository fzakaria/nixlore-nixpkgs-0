From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] discordchatexporter-desktop: add philocalyst to maintainers
Date: Tue, 18 Aug 2026 01:58:35 +0000
Message-ID: <553777.patch.15200897ace6@nixpkgs.nixlore.dev>
In-Reply-To: <553777@nixpkgs.nixlore.dev>
References: <553777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553777/commits/15200897ace6946a81bffe83d57577dd2350aaba
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/discordchatexporter-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/di/discordchatexporter-desktop/package.nix b/pkgs/by-name/di/discordchatexporter-desktop/package.nix
index 98d4e8675dc3..4317f866be48 100644
--- a/pkgs/by-name/di/discordchatexporter-desktop/package.nix
+++ b/pkgs/by-name/di/discordchatexporter-desktop/package.nix
@@ -40,6 +40,7 @@ buildDotnetModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       phanirithvij
       willow
+      philocalyst
     ];
     platforms = [
       "x86_64-linux"
