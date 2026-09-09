From: =?utf-8?q?Mart=C3=ADn_Alpuente?= <git@martinalpuente.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audiowaveform: fix changelog URL
Date: Wed, 09 Sep 2026 22:39:41 +0000
Message-ID: <561746.patch.aa2d30638629@nixpkgs.nixlore.dev>
In-Reply-To: <561746@nixpkgs.nixlore.dev>
References: <561746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561746/commits/aa2d306386295ee19a26f9d8505746a1cc81c191
X-GitHub-Login: martinalpuente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiowaveform/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/audiowaveform/package.nix b/pkgs/by-name/au/audiowaveform/package.nix
index b03ab73e9b9f..6e9bbc5631c7 100644
--- a/pkgs/by-name/au/audiowaveform/package.nix
+++ b/pkgs/by-name/au/audiowaveform/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
       Waveform data can be used to produce a visual rendering of the audio, similar in appearance to audio editing applications.
     '';
     homepage = "https://github.com/bbc/audiowaveform";
-    changelog = "https://github.com/bbc/audiowaveform/blob/${version}/ChangeLog";
+    changelog = "https://github.com/bbc/audiowaveform/blob/${version}/CHANGELOG.md";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ edbentley ];
