From: "YamaD" <me@dyama.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmd: 2.112.1 -> 2.114.0
Date: Sun, 29 Nov 2026 06:49:33 +0000
Message-ID: <594916.patch.4764587c87ec@nixpkgs.nixlore.dev>
In-Reply-To: <594916@nixpkgs.nixlore.dev>
References: <594916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594916/commits/4764587c87ecc3b864d768c1f7e2e715ed2d8fe5
X-GitHub-Login: yamader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://dlang.org/changelog/2.113.0.html
Changelog: https://dlang.org/changelog/2.114.0.html
---
 pkgs/by-name/dm/dmd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dm/dmd/package.nix b/pkgs/by-name/dm/dmd/package.nix
index 1813e4672c9f..dab6fcd4a3bd 100644
--- a/pkgs/by-name/dm/dmd/package.nix
+++ b/pkgs/by-name/dm/dmd/package.nix
@@ -1,5 +1,5 @@
 import ./generic.nix {
-  version = "2.112.1";
-  dmdHash = "sha256-UqNNUGoGmOV0lGNCGaFk8HbOE01qD55WuJ8NyQzqLJs=";
-  phobosHash = "sha256-CNvDSlerOXh6Qn060MNaSF1IIcbrcZzljyIxkm+TQQ0=";
+  version = "2.114.0";
+  dmdHash = "sha256-9KsjjgQCBfmYAeAr6s5mnCe292YS0BS82m2ysllJXmc=";
+  phobosHash = "sha256-0UEb/fKNijE5/naWt1HrMSEFkyWB4N+evsuEVj19AJk=";
 }
