From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stalwart-vandelay: update license metadata
Date: Fri, 04 Dec 2026 03:19:02 +0000
Message-ID: <597317.patch.e7df9ecb50cc@nixpkgs.nixlore.dev>
In-Reply-To: <597317@nixpkgs.nixlore.dev>
References: <597317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597317/commits/e7df9ecb50cced9b1535ffd5579ef21574bdf616
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* between 1.x and 2.x, upstream changed license from
  Apache v2 or MIT -> AGPL v3 or SELv2
---
 pkgs/by-name/st/stalwart-vandelay/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-vandelay/package.nix b/pkgs/by-name/st/stalwart-vandelay/package.nix
index e94e1dd69a4b..0083baa5ce3a 100644
--- a/pkgs/by-name/st/stalwart-vandelay/package.nix
+++ b/pkgs/by-name/st/stalwart-vandelay/package.nix
@@ -53,8 +53,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/stalwartlabs/vandelay";
     changelog = "https://github.com/stalwartlabs/vandelay/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.OR [
-      lib.licenses.mit
-      lib.licenses.asl20
+      lib.licenses.agpl3Only
+      lib.licenses.stalwart
     ];
     mainProgram = "vandelay";
     maintainers = with lib.maintainers; [
