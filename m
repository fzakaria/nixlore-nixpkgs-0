From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pretalx: fix typo in schedule-editor pname
Date: Thu, 04 Dec 2025 13:35:15 +0000
Message-ID: <467830.patch.37a27de2ddba@nixpkgs.nixlore.dev>
In-Reply-To: <467830@nixpkgs.nixlore.dev>
References: <467830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467830/commits/37a27de2ddba31540359c2a7dfb1718ae8fd298b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretalx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index b78e67a40d51..d19876d38926 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -48,7 +48,7 @@ let
   };
 
   pretix-schedule-editor = buildNpmPackage {
-    pname = "pretalx-schedule-editorc";
+    pname = "pretalx-schedule-editor";
     inherit version src;
 
     sourceRoot = "${src.name}/src/pretalx/frontend/schedule-editor";
