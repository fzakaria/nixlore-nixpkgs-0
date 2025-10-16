From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] beets: small buildInputs formatting
Date: Thu, 16 Oct 2025 10:15:15 +0000
Message-ID: <452540.patch.1af12add21c4@nixpkgs.nixlore.dev>
In-Reply-To: <452540@nixpkgs.nixlore.dev>
References: <452540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452540/commits/1af12add21c4a56d5b1aa7e769dd08ac36bf225c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/common.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
index decd9c2b1313..b2b0887530de 100644
--- a/pkgs/tools/audio/beets/common.nix
+++ b/pkgs/tools/audio/beets/common.nix
@@ -121,13 +121,11 @@ python3Packages.buildPythonApplication {
   ]
   ++ extraNativeBuildInputs;
 
-  buildInputs = [
-  ]
-  ++ (with gst_all_1; [
+  buildInputs = with gst_all_1; [
     gst-plugins-base
     gst-plugins-good
     gst-plugins-ugly
-  ]);
+  ];
 
   outputs = [
     "out"
