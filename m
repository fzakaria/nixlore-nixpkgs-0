From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yt-dlp: 2026.03.17 -> 2026.06.09
Date: Wed, 10 Jun 2026 13:28:10 +0000
Message-ID: <530362.patch.f8959924dc79@nixpkgs.nixlore.dev>
In-Reply-To: <530362@nixpkgs.nixlore.dev>
References: <530362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530362/commits/f8959924dc795a459f58f19404664486f063d88c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/yt-dlp/yt-dlp/releases/tag/2026.06.09
Diff: https://github.com/yt-dlp/yt-dlp/compare/2026.03.17...2026.06.09
(cherry picked from commit 2e3ee357600b50590166880b686e479bdf9a3da6)
---
 pkgs/by-name/yt/yt-dlp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index 9beb3ddae167..d02d3c968c27 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -32,14 +32,14 @@ python3Packages.buildPythonApplication rec {
   # The websites yt-dlp deals with are a very moving target. That means that
   # downloads break constantly. Because of that, updates should always be backported
   # to the latest stable release.
-  version = "2026.03.17";
+  version = "2026.06.09";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yt-dlp";
     repo = "yt-dlp";
     tag = version;
-    hash = "sha256-A4LUCuKCjpVAOJ8jNoYaC3mRCiKH0/wtcsle0YfZyTA=";
+    hash = "sha256-ykqTDPzKKIWRGSQmw2esCRKyYqDZKXRYDeba888tkDU=";
   };
 
   postPatch = ''
