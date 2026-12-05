From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-teleport: enable structuredAttrs
Date: Sat, 05 Dec 2026 19:35:42 +0000
Message-ID: <598072.patch.bfed10638801@nixpkgs.nixlore.dev>
In-Reply-To: <598072@nixpkgs.nixlore.dev>
References: <598072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598072/commits/bfed106388011caf2b8ef915b42c2d5e9534c65c
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/obs-teleport/package.nix           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-teleport/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-teleport/package.nix
index faa8262b5486..c1ad1fe9afaa 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-teleport/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-teleport/package.nix
@@ -50,6 +50,8 @@ buildGoModule rec {
 
   passthru.updateScript = nix-update-script { };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "OBS Studio plugin for an open NDI-like replacement";
     homepage = "https://github.com/fzwoch/obs-teleport";
