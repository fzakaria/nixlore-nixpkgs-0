From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] croc: remove SuperSandro2000 from maintainers
Date: Sat, 31 Oct 2026 14:49:30 +0000
Message-ID: <581426.patch.1adc99d93547@nixpkgs.nixlore.dev>
In-Reply-To: <581426@nixpkgs.nixlore.dev>
References: <581426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581426/commits/1adc99d93547f46fb0fa4c4eb8e109399e73d3b3
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 715505d0c1780ed8c725d96f0a6f739d48953e23)
---
 pkgs/by-name/cr/croc/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/cr/croc/package.nix b/pkgs/by-name/cr/croc/package.nix
index 7e7564eacc0a..6c54f91f9708 100644
--- a/pkgs/by-name/cr/croc/package.nix
+++ b/pkgs/by-name/cr/croc/package.nix
@@ -70,7 +70,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       equirosa
-      SuperSandro2000
       ryan4yin
       kaynetik
     ];
