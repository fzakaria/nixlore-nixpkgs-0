From: "Agent" <max.blomstervall@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanban: update homepage URL to kanban.rs
Date: Tue, 21 Jul 2026 05:07:52 +0000
Message-ID: <544072.patch.35eef6e660f4@nixpkgs.nixlore.dev>
In-Reply-To: <544072@nixpkgs.nixlore.dev>
References: <544072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544072/commits/35eef6e660f47896aca2e67c8359228bdfacba96
X-GitHub-Login: fulsomenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanban/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kanban/package.nix b/pkgs/by-name/ka/kanban/package.nix
index f5e519993705..d3e3b48c9e9b 100644
--- a/pkgs/by-name/ka/kanban/package.nix
+++ b/pkgs/by-name/ka/kanban/package.nix
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       built with Rust. Features include file persistence, keyboard-driven
       navigation, multi-select capabilities, and sprint management.
     '';
-    homepage = "https://kanban.yoon.se";
+    homepage = "https://kanban.rs";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fulsomenko ];
     mainProgram = "kanban";
