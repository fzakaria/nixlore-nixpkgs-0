From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yt-dlp-ejs: add pythonImportsCheck
Date: Thu, 11 Dec 2025 06:30:36 +0000
Message-ID: <469823.patch.4f3319b37125@nixpkgs.nixlore.dev>
In-Reply-To: <469823@nixpkgs.nixlore.dev>
References: <469823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469823/commits/4f3319b37125b34f54258aecedc75a652aaab877
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yt-dlp-ejs/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/yt-dlp-ejs/default.nix b/pkgs/development/python-modules/yt-dlp-ejs/default.nix
index 98c54a6b1c8c..cd4f11303a3d 100644
--- a/pkgs/development/python-modules/yt-dlp-ejs/default.nix
+++ b/pkgs/development/python-modules/yt-dlp-ejs/default.nix
@@ -40,6 +40,8 @@ buildPythonPackage rec {
     pnpm.configHook
   ];
 
+  pythonImportsCheck = [ "yt_dlp_ejs" ];
+
   meta = {
     changelog = "https://github.com/yt-dlp/ejs/releases/tag/${version}";
     description = "External JavaScript for yt-dlp supporting many runtimes";
