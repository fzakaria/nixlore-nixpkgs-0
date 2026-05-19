From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.mpvqt: 1.1.1 -> 1.2.1
Date: Tue, 19 May 2026 01:17:30 +0000
Message-ID: <521780.patch.f2d9a7c7e2a6@nixpkgs.nixlore.dev>
In-Reply-To: <521780@nixpkgs.nixlore.dev>
References: <521780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521780/commits/f2d9a7c7e2a68868272470ebaeb99e0c961071d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/mpvqt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/misc/mpvqt/default.nix b/pkgs/kde/misc/mpvqt/default.nix
index c70e01e0c0cf..4b79b81d2eae 100644
--- a/pkgs/kde/misc/mpvqt/default.nix
+++ b/pkgs/kde/misc/mpvqt/default.nix
@@ -9,14 +9,14 @@
 
 mkKdeDerivation rec {
   pname = "mpvqt";
-  version = "1.1.1";
+  version = "1.2.1";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "libraries";
     repo = "mpvqt";
     tag = "v${version}";
-    hash = "sha256-qscubUiej/OqQI+V9gxQb7eVa3L2FJ5koqgXFoBw8tU=";
+    hash = "sha256-R9EkJPAiYwq206TJRDLpx/RcfeI0tDSXk1/KrRoASLU=";
   };
 
   extraBuildInputs = [ qtdeclarative ];
