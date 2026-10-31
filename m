From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] portmaster: add azahi to maintainers
Date: Sat, 31 Oct 2026 19:33:25 +0000
Message-ID: <581504.patch.249bc01aee1f@nixpkgs.nixlore.dev>
In-Reply-To: <581504@nixpkgs.nixlore.dev>
References: <581504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581504/commits/249bc01aee1ff50945faa046a4014ddb3330f6bc
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portmaster/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
index fa2ee2ecb611..35ee19ff9222 100644
--- a/pkgs/by-name/po/portmaster/package.nix
+++ b/pkgs/by-name/po/portmaster/package.nix
@@ -293,6 +293,7 @@ buildGoModule (finalAttrs: {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       WitteShadovv
+      azahi
       nyabinary
     ];
     mainProgram = "portmaster";
