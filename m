From: "Mohammad Alhussan" <malhussan@meshcloud.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] meshstack-cli: add malhussan to maintainers
Date: Wed, 25 Nov 2026 13:25:57 +0000
Message-ID: <593065.patch.8de117ab5ef8@nixpkgs.nixlore.dev>
In-Reply-To: <593065@nixpkgs.nixlore.dev>
References: <593065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593065/commits/8de117ab5ef8f58caac393efcfe6a8be43990264
X-GitHub-Login: malhussan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meshstack-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/me/meshstack-cli/package.nix b/pkgs/by-name/me/meshstack-cli/package.nix
index 5b129b8483c6..66ce8ddb423a 100644
--- a/pkgs/by-name/me/meshstack-cli/package.nix
+++ b/pkgs/by-name/me/meshstack-cli/package.nix
@@ -53,6 +53,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       grubmeshi
+      malhussan
     ];
     mainProgram = "meshstack";
   };
