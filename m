From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ags: drop myself from maintainers
Date: Tue, 21 Jul 2026 16:26:05 +0000
Message-ID: <544276.patch.fb268d330d7e@nixpkgs.nixlore.dev>
In-Reply-To: <544276@nixpkgs.nixlore.dev>
References: <544276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544276/commits/fb268d330d7ed5b78ce419b84e00a99ce62fabf4
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/ags/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ag/ags/package.nix b/pkgs/by-name/ag/ags/package.nix
index db7d52b8fdfe..6db1aab7991b 100644
--- a/pkgs/by-name/ag/ags/package.nix
+++ b/pkgs/by-name/ag/ags/package.nix
@@ -105,7 +105,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/Aylur/ags/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
-      PerchunPak
       johnrtitor
     ];
     mainProgram = "ags";
