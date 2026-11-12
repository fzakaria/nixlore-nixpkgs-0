From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-actions-lock: add mdaniels5757 as co-maintainer
Date: Thu, 12 Nov 2026 21:08:12 +0000
Message-ID: <587373.patch.3646d8a687d7@nixpkgs.nixlore.dev>
In-Reply-To: <587373@nixpkgs.nixlore.dev>
References: <587373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587373/commits/3646d8a687d741f1f6a2de3f8617f6f49757f03a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-actions-lock/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gh/gh-actions-lock/package.nix b/pkgs/by-name/gh/gh-actions-lock/package.nix
index 35425125a9cb..79ba9449856a 100644
--- a/pkgs/by-name/gh/gh-actions-lock/package.nix
+++ b/pkgs/by-name/gh/gh-actions-lock/package.nix
@@ -59,6 +59,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       kachick
+      mdaniels5757
     ];
     mainProgram = "gh-actions-lock";
     platforms = with lib.platforms; unix ++ windows;
