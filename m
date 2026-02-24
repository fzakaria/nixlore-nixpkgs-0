From: "Max Blomstervall" <max.blomstervall@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanban: update homepage URL to landing page
Date: Tue, 24 Feb 2026 00:30:12 +0000
Message-ID: <493492.patch.371039cc4d19@nixpkgs.nixlore.dev>
In-Reply-To: <493492@nixpkgs.nixlore.dev>
References: <493492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493492/commits/371039cc4d1984fe827908517699904cbdb34589
X-GitHub-Login: fulsomenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanban/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kanban/package.nix b/pkgs/by-name/ka/kanban/package.nix
index f0b5c5169f94..c4f9ff3d37cc 100644
--- a/pkgs/by-name/ka/kanban/package.nix
+++ b/pkgs/by-name/ka/kanban/package.nix
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       built with Rust. Features include file persistence, keyboard-driven
       navigation, multi-select capabilities, and sprint management.
     '';
-    homepage = "https://github.com/fulsomenko/kanban";
+    homepage = "https://kanban.yoon.se";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fulsomenko ];
     mainProgram = "kanban";
