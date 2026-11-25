From: "Henry Dettmer" <hdettmer@meshcloud.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] meshstack-cli: add henryde to maintainers
Date: Wed, 25 Nov 2026 12:44:15 +0000
Message-ID: <593044.patch.84019a291057@nixpkgs.nixlore.dev>
In-Reply-To: <593044@nixpkgs.nixlore.dev>
References: <593044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593044/commits/84019a291057a150aee6c80f5a1913ef1b3cec68
X-GitHub-Login: henryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meshstack-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/me/meshstack-cli/package.nix b/pkgs/by-name/me/meshstack-cli/package.nix
index 66ce8ddb423a..b719589cf099 100644
--- a/pkgs/by-name/me/meshstack-cli/package.nix
+++ b/pkgs/by-name/me/meshstack-cli/package.nix
@@ -53,6 +53,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       grubmeshi
+      henryde
       malhussan
     ];
     mainProgram = "meshstack";
