From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glasstty-ttf: set pname and version
Date: Wed, 04 Feb 2026 00:02:14 +0000
Message-ID: <486764.patch.096ae5e098a3@nixpkgs.nixlore.dev>
In-Reply-To: <486764@nixpkgs.nixlore.dev>
References: <486764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486764/commits/096ae5e098a31baed33e1b2c2096ebe8a19301e6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glasstty-ttf/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gl/glasstty-ttf/package.nix b/pkgs/by-name/gl/glasstty-ttf/package.nix
index be84069f6939..677f8ccf3ee9 100644
--- a/pkgs/by-name/gl/glasstty-ttf/package.nix
+++ b/pkgs/by-name/gl/glasstty-ttf/package.nix
@@ -5,6 +5,9 @@
 }:
 runCommand "glasstty-ttf"
   {
+    pname = "glasstty-ttf";
+    version = "0-unstable-2018-08-07";
+
     src = fetchurl {
       url = "https://github.com/svofski/glasstty/raw/2c47ac1a0065f8b12d9732257993833d8227e3e5/Glass_TTY_VT220.ttf";
       sha256 = "sha256-2NYJaSWNr1Seuqdd7nLjA7tAMs/SAvl3uAe3uDoLLO4=";
