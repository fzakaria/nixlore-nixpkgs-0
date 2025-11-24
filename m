From: "Benoit de Chezelles" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zuban: add bew as maintainer
Date: Mon, 24 Nov 2025 10:46:53 +0000
Message-ID: <464530.patch.2a96e60a95a0@nixpkgs.nixlore.dev>
In-Reply-To: <464530@nixpkgs.nixlore.dev>
References: <464530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464530/commits/2a96e60a95a04e0a36358ab5c538d3bdd0961de4
X-GitHub-Login: Safenein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zu/zuban/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zu/zuban/package.nix b/pkgs/by-name/zu/zuban/package.nix
index 171b5ae32757..3100f787a175 100644
--- a/pkgs/by-name/zu/zuban/package.nix
+++ b/pkgs/by-name/zu/zuban/package.nix
@@ -46,6 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://zubanls.com/blog/";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
+      bew
       mcjocobe
     ];
     platforms = lib.platforms.all;
