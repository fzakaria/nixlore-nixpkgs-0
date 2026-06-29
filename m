From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix
Date: Mon, 29 Jun 2026 12:52:11 +0000
Message-ID: <536646.patch.3856769b6858@nixpkgs.nixlore.dev>
In-Reply-To: <536646@nixpkgs.nixlore.dev>
References: <536646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536646/commits/3856769b685867bf09e15bc55ed3d52685ab1b52
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/pr/prometheus-netzservice-swka-exporter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prometheus-netzservice-swka-exporter/package.nix b/pkgs/by-name/pr/prometheus-netzservice-swka-exporter/package.nix
index 78cff48afae1..82f99b1839a0 100644
--- a/pkgs/by-name/pr/prometheus-netzservice-swka-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-netzservice-swka-exporter/package.nix
@@ -31,6 +31,6 @@ buildGoModule {
     homepage = "https://git.project-insanity.org/onny/netzservice-swka-exporter";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ onny ];
-    mainProgram = "netzservice-swka-exporter";
+    mainProgram = "cmd";
   };
 }
