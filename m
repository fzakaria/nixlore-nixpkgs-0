From: "Adriel Velazquez" <AdrielVelazquez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fleet-{orbit,desktop}: add lucasmrod and nulmete as maintainers
Date: Wed, 07 Oct 2026 14:35:55 +0000
Message-ID: <571345.patch.7fbba158f8c9@nixpkgs.nixlore.dev>
In-Reply-To: <571345@nixpkgs.nixlore.dev>
References: <571345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571345/commits/7fbba158f8c9d025d2972cf6c4139cbbd45b6ba7
X-GitHub-Login: AdrielVelazquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fleet-desktop/package.nix | 2 ++
 pkgs/by-name/fl/fleet-orbit/package.nix   | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/by-name/fl/fleet-desktop/package.nix b/pkgs/by-name/fl/fleet-desktop/package.nix
index 162dc3617700..04a8ff5bcb0b 100644
--- a/pkgs/by-name/fl/fleet-desktop/package.nix
+++ b/pkgs/by-name/fl/fleet-desktop/package.nix
@@ -57,6 +57,8 @@ buildGoModule {
     maintainers = with lib.maintainers; [
       adrielvelazquez
       faukah
+      lucasmrod
+      nulmete
     ];
     platforms = lib.platforms.linux;
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
diff --git a/pkgs/by-name/fl/fleet-orbit/package.nix b/pkgs/by-name/fl/fleet-orbit/package.nix
index a655ea0a218c..895f454ab1b2 100644
--- a/pkgs/by-name/fl/fleet-orbit/package.nix
+++ b/pkgs/by-name/fl/fleet-orbit/package.nix
@@ -66,6 +66,8 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       adrielvelazquez
       faukah
+      lucasmrod
+      nulmete
     ];
     platforms = lib.platforms.linux;
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
