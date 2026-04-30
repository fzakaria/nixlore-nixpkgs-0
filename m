From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mopidy: add ffmpeg support
Date: Thu, 30 Apr 2026 20:42:25 +0000
Message-ID: <515175.patch.07ce5968b9d5@nixpkgs.nixlore.dev>
In-Reply-To: <515175@nixpkgs.nixlore.dev>
References: <515175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515175/commits/07ce5968b9d51937a70dfa3d7b8749f7a30be5a6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fc4b030491e02cef5a07e55101545f26af4a3ef8)
---
 pkgs/applications/audio/mopidy/mopidy.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/mopidy/mopidy.nix b/pkgs/applications/audio/mopidy/mopidy.nix
index b0beb5a8a516..6331317eb24f 100644
--- a/pkgs/applications/audio/mopidy/mopidy.nix
+++ b/pkgs/applications/audio/mopidy/mopidy.nix
@@ -34,6 +34,7 @@ pythonPackages.buildPythonApplication rec {
       gst-plugins-good
       gst-plugins-ugly
       gst-plugins-rs
+      gst-libav
     ]
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ pipewire ];
 
