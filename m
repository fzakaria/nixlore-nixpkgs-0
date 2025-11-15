From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmus: pin to ffmpeg 7 to fix build
Date: Sat, 15 Nov 2025 12:45:57 +0000
Message-ID: <461905.patch.0e7d61818afd@nixpkgs.nixlore.dev>
In-Reply-To: <461905@nixpkgs.nixlore.dev>
References: <461905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461905/commits/0e7d61818afd3d4ceaff015026896e098e26ef3a
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://hydra.nixos.org/build/313309980

ZHF: #457852

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17c0f242d5f6..1ee567d3b816 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10735,6 +10735,7 @@ with pkgs;
 
   cmus = callPackage ../applications/audio/cmus {
     libjack = libjack2;
+    ffmpeg = ffmpeg_7;
   };
 
   cni = callPackage ../applications/networking/cluster/cni { };
