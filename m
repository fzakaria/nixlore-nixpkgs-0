From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arduino-create-agent: use go 1.24
Date: Mon, 15 Dec 2025 16:56:03 +0000
Message-ID: <471075.patch.e91de1fbbc6d@nixpkgs.nixlore.dev>
In-Reply-To: <471075@nixpkgs.nixlore.dev>
References: <471075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471075/commits/e91de1fbbc6d6d50e399baf42630c9894880269c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 59d0d515359151a4a61b84ecd6bffb2d47fef4a5)
---
 pkgs/by-name/ar/arduino-create-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arduino-create-agent/package.nix b/pkgs/by-name/ar/arduino-create-agent/package.nix
index 093eee137e65..4b5883ffc5d6 100644
--- a/pkgs/by-name/ar/arduino-create-agent/package.nix
+++ b/pkgs/by-name/ar/arduino-create-agent/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
   stdenv,
-  buildGoModule,
+  buildGo124Module,
   fetchFromGitHub,
   go-task,
 }:
 
-buildGoModule rec {
+buildGo124Module rec {
   pname = "arduino-create-agent";
   version = "1.7.0";
 
