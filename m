From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gallery-dl: 1.31.9 -> 1.31.10
Date: Tue, 31 Mar 2026 06:35:18 +0000
Message-ID: <501541.c4160276017@nixpkgs.nixlore.dev>
In-Reply-To: <501541@nixpkgs.nixlore.dev>
References: <501541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501541#issuecomment-4160276017
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The author mirrored the original repo (prior to the history rewrite) on [Codeberg](https://codeberg.org/mikf/gallery-dl) and [GitLab](https://gitlab.com/mikf/gallery-dl). Using the mirrors works as a temporary solution until the rewritten GitHub repo gets a new tag:

```patch
diff --git a/pkgs/by-name/ga/gallery-dl/package.nix b/pkgs/by-name/ga/gallery-dl/package.nix
index acd57ceab7980..e14efc3c0ab64 100644
--- a/pkgs/by-name/ga/gallery-dl/package.nix
+++ b/pkgs/by-name/ga/gallery-dl/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   nix-update-script,
   yt-dlp,
   python3Packages,
@@ -11,7 +11,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "1.31.10";
   pyproject = true;
 
-  src = fetchFromGitHub {
+  src = fetchFromCodeberg {
     owner = "mikf";
     repo = "gallery-dl";
     tag = "v${finalAttrs.version}";

```
