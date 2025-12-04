From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] pretalx: fix typo in schedule-editor pname
Date: Thu, 04 Dec 2025 01:08:30 +0000
Message-ID: <467674.patch.5e32864bcf2b@nixpkgs.nixlore.dev>
In-Reply-To: <467674@nixpkgs.nixlore.dev>
References: <467674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467674/commits/5e32864bcf2b345770438486e44418833b97a5bc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 37a27de2ddba31540359c2a7dfb1718ae8fd298b)
---
 pkgs/by-name/pr/pretalx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index d47ddd8126fc..0c6079196e68 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -48,7 +48,7 @@ let
   };
 
   pretix-schedule-editor = buildNpmPackage {
-    pname = "pretalx-schedule-editorc";
+    pname = "pretalx-schedule-editor";
     inherit version src;
 
     sourceRoot = "${src.name}/src/pretalx/frontend/schedule-editor";
