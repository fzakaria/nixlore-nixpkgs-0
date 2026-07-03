From: "Ian Kilgore" <iank@iank.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] liquid-dsp: run tests
Date: Fri, 03 Jul 2026 06:15:55 +0000
Message-ID: <538038.patch.e386d14879aa@nixpkgs.nixlore.dev>
In-Reply-To: <538038@nixpkgs.nixlore.dev>
References: <538038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538038/commits/e386d14879aa642d21aa7c4059466ac57aab3b1d
X-GitHub-Login: iank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/liquid-dsp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/liquid-dsp/default.nix b/pkgs/development/libraries/liquid-dsp/default.nix
index c13ee64b5119..6b4ce1c17233 100644
--- a/pkgs/development/libraries/liquid-dsp/default.nix
+++ b/pkgs/development/libraries/liquid-dsp/default.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation rec {
     ./include-stdarg.patch
   ];
 
+  doCheck = true;
+
   meta = {
     homepage = "https://liquidsdr.org/";
     description = "Digital signal processing library for software-defined radios";
