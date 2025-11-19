From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich-go: add diogotcorreia to maintainers
Date: Wed, 19 Nov 2025 22:18:44 +0000
Message-ID: <463311.patch.f7dfeb40d646@nixpkgs.nixlore.dev>
In-Reply-To: <463311@nixpkgs.nixlore.dev>
References: <463311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463311/commits/f7dfeb40d646daba2c7c3f7ccd715102b4abdf95
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich-go/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/immich-go/package.nix b/pkgs/by-name/im/immich-go/package.nix
index 3bf6a481767a..66737ed9d64f 100644
--- a/pkgs/by-name/im/immich-go/package.nix
+++ b/pkgs/by-name/im/immich-go/package.nix
@@ -72,7 +72,10 @@ buildGoModule rec {
     homepage = "https://github.com/simulot/immich-go";
     mainProgram = "immich-go";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ kai-tub ];
+    maintainers = with lib.maintainers; [
+      diogotcorreia
+      kai-tub
+    ];
     changelog = "https://github.com/simulot/immich-go/releases/tag/${src.tag}";
   };
 }
