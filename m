From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoscope: remove aaronjheng from maintainers
Date: Sun, 14 Sep 2025 13:30:57 +0000
Message-ID: <442906.patch.99210457d100@nixpkgs.nixlore.dev>
In-Reply-To: <442906@nixpkgs.nixlore.dev>
References: <442906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442906/commits/99210457d100fdf10d8f1644eb0348bbe9843ad9
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protoscope/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/protoscope/package.nix b/pkgs/by-name/pr/protoscope/package.nix
index 83a763dc6fd1..b44209b93b91 100644
--- a/pkgs/by-name/pr/protoscope/package.nix
+++ b/pkgs/by-name/pr/protoscope/package.nix
@@ -27,6 +27,6 @@ buildGoModule {
     mainProgram = "protoscope";
     homepage = "https://github.com/protocolbuffers/protoscope";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ aaronjheng ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
