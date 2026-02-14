From: "DuskyElf" <91879372+DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/24] opencode: add DuskyElf to maintainers
Date: Sat, 14 Feb 2026 11:48:47 +0000
Message-ID: <490360.patch.c0669b016b10@nixpkgs.nixlore.dev>
In-Reply-To: <490360@nixpkgs.nixlore.dev>
References: <490360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490360/commits/c0669b016b10dfec125bdedb96a9680f063cf381
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7eb64103659920b5e3c5cb5e2f7e88777a0f51ff)
---
 pkgs/by-name/op/opencode/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 8c6bd4610ba1..f748828d816c 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -168,6 +168,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       delafthi
       graham33
+      DuskyElf
     ];
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
     platforms = [
