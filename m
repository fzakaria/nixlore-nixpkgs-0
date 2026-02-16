From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] smfh: disown by arthsmn
Date: Mon, 16 Feb 2026 12:36:00 +0000
Message-ID: <491022.patch.a4028eda3f4a@nixpkgs.nixlore.dev>
In-Reply-To: <491022@nixpkgs.nixlore.dev>
References: <491022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491022/commits/a4028eda3f4ad0af3f6f973d3281192d27fcbec7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 650e665abe67effd04a5614e6c5675eced60ae31)
---
 pkgs/by-name/sm/smfh/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sm/smfh/package.nix b/pkgs/by-name/sm/smfh/package.nix
index 053ab07a4531..fa1838c4c1c3 100644
--- a/pkgs/by-name/sm/smfh/package.nix
+++ b/pkgs/by-name/sm/smfh/package.nix
@@ -21,7 +21,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Sleek Manifest File Handler";
     homepage = "https://github.com/feel-co/smfh";
     license = lib.licenses.agpl3Only;
-    maintainers = [ lib.maintainers.arthsmn ];
     teams = [ lib.teams.feel-co ];
     mainProgram = "smfh";
   };
