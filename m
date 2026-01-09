From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] materialgram: 6.2.3.1 -> 6.4.0.1
Date: Fri, 09 Jan 2026 20:03:03 +0000
Message-ID: <478508.patch.bfe2659fc65d@nixpkgs.nixlore.dev>
In-Reply-To: <478508@nixpkgs.nixlore.dev>
References: <478508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478508/commits/bfe2659fc65d5cafc97fab52616b4c2f5946997e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kukuruzka165/materialgram/releases/tag/v6.4.0.1
(cherry picked from commit e911562d9cae7062bd7a64166af5553b59991afa)
---
 pkgs/by-name/ma/materialgram/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/materialgram/package.nix b/pkgs/by-name/ma/materialgram/package.nix
index 23250c7b9066..c84e123cb96d 100644
--- a/pkgs/by-name/ma/materialgram/package.nix
+++ b/pkgs/by-name/ma/materialgram/package.nix
@@ -11,12 +11,12 @@ telegram-desktop.override {
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (
     finalAttrs: previousAttrs: {
       pname = "materialgram-unwrapped";
-      version = "6.2.3.1";
+      version = "6.4.0.1";
 
       src = fetchFromGitHub {
         owner = "kukuruzka165";
         repo = "materialgram";
-        hash = "sha256-wWg45n6Da/f2j3rT8PNNEN5uuX8rMzZNbHAA2wL8NLA=";
+        hash = "sha256-aNgvuuowyhEYUm5ie2vxCsdpaDuuZ/3xZJqWA0bN5Lc=";
         tag = "v${finalAttrs.version}";
         fetchSubmodules = true;
       };
