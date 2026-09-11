From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwig-studio: inherit license in wrapper
Date: Fri, 11 Sep 2026 05:46:15 +0000
Message-ID: <562155.patch.0ca6a47ebf38@nixpkgs.nixlore.dev>
In-Reply-To: <562155@nixpkgs.nixlore.dev>
References: <562155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562155/commits/0ca6a47ebf38995eb619f68f488248d12124a219
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/bitwig-studio/bitwig-wrapper.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-wrapper.nix b/pkgs/applications/audio/bitwig-studio/bitwig-wrapper.nix
index 0bda040b093c..d8506c349d2d 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-wrapper.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-wrapper.nix
@@ -46,4 +46,6 @@ stdenv.mkDerivation {
       cp ${wrapper} $out/bin/bitwig-studio
       cp -r ${bitwig-studio-unwrapped}/share $out
     '';
+
+  meta.license = bitwig-studio-unwrapped.meta.license;
 }
