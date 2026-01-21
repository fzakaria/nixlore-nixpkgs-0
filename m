From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alsa-lib-with-plugins: set pname and version
Date: Wed, 21 Jan 2026 22:26:03 +0000
Message-ID: <482449.patch.28299ca836c1@nixpkgs.nixlore.dev>
In-Reply-To: <482449@nixpkgs.nixlore.dev>
References: <482449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482449/commits/28299ca836c1d99b8259d83799bac08623e6e728
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-lib-with-plugins/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/al/alsa-lib-with-plugins/package.nix b/pkgs/by-name/al/alsa-lib-with-plugins/package.nix
index 0eb4a9ca72e5..f61331f5b56c 100644
--- a/pkgs/by-name/al/alsa-lib-with-plugins/package.nix
+++ b/pkgs/by-name/al/alsa-lib-with-plugins/package.nix
@@ -15,6 +15,7 @@ let
 in
 runCommand "${alsa-lib.pname}-${alsa-lib.version}"
   {
+    inherit (alsa-lib) pname version;
     meta = {
       description = "Wrapper to ease access to ALSA plugins";
       mainProgram = "aserver";
