From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] timetagger: fix passthru eval
Date: Fri, 17 Apr 2026 11:29:09 +0000
Message-ID: <510860.patch.cc161989516f@nixpkgs.nixlore.dev>
In-Reply-To: <510860@nixpkgs.nixlore.dev>
References: <510860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510860/commits/cc161989516f9a61617ffcec358cb8fe3597361d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ti/timetagger/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ti/timetagger/package.nix b/pkgs/by-name/ti/timetagger/package.nix
index 93a6a542a67d..57dd46dd6fea 100644
--- a/pkgs/by-name/ti/timetagger/package.nix
+++ b/pkgs/by-name/ti/timetagger/package.nix
@@ -24,7 +24,6 @@ python3.pkgs.buildPythonApplication {
     timetagger
   ];
 
-  format = "custom";
   installPhase = ''
     mkdir -p $out/bin
     echo "#!${python3.interpreter}" >> $out/bin/timetagger
