From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/48] python3Packages.buildcatrust: enable structuredAttrs
Date: Mon, 27 Jul 2026 10:43:08 +0000
Message-ID: <546248.patch.7223b0ef61dd@nixpkgs.nixlore.dev>
In-Reply-To: <546248@nixpkgs.nixlore.dev>
References: <546248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546248/commits/7223b0ef61dd78bcd6ce33cb0c9982f02b4191a2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/buildcatrust/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/buildcatrust/default.nix b/pkgs/development/python-modules/buildcatrust/default.nix
index 44460c7ce337..718617c113dc 100644
--- a/pkgs/development/python-modules/buildcatrust/default.nix
+++ b/pkgs/development/python-modules/buildcatrust/default.nix
@@ -30,6 +30,8 @@ buildPythonPackage (finalAttrs: {
     "buildcatrust.cli"
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Build SSL/TLS trust stores";
     mainProgram = "buildcatrust";
