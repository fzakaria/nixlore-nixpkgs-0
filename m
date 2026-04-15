From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corrscope: Relax ruamel-yaml dep
Date: Wed, 15 Apr 2026 12:18:46 +0000
Message-ID: <510282.patch.6f69eaf0113d@nixpkgs.nixlore.dev>
In-Reply-To: <510282@nixpkgs.nixlore.dev>
References: <510282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510282/commits/6f69eaf0113dd0bef34936f0919dd7dad237a4b3
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corrscope/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/co/corrscope/package.nix b/pkgs/by-name/co/corrscope/package.nix
index 6e97bb8c74ee..4dd648b3fecf 100644
--- a/pkgs/by-name/co/corrscope/package.nix
+++ b/pkgs/by-name/co/corrscope/package.nix
@@ -61,6 +61,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ]
   );
 
+  pythonRelaxDeps = [
+    "ruamel-yaml"
+  ];
+
   dontWrapQtApps = true;
 
   preFixup = ''
