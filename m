From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mopidy: add ffmpeg support
Date: Mon, 08 Dec 2025 11:29:13 +0000
Message-ID: <468949.patch.fc4b030491e0@nixpkgs.nixlore.dev>
In-Reply-To: <468949@nixpkgs.nixlore.dev>
References: <468949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468949/commits/fc4b030491e02cef5a07e55101545f26af4a3ef8
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
