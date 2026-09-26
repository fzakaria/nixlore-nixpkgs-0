From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.18.53 -> 6.18.54
Date: Sat, 26 Sep 2026 08:57:29 +0000
Message-ID: <567106.patch.dbf3d95e1ef4@nixpkgs.nixlore.dev>
In-Reply-To: <567106@nixpkgs.nixlore.dev>
References: <567106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567106/commits/dbf3d95e1ef46523bc22088fb994482b6639753a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.54-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.53-xanmod1..6.18.54-xanmod1?from_project_id=51590166

(cherry picked from commit d2b720818b0975ba4ba28327f71f3dac100f9a1a)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index af09d19e91dc..ca507f24aedf 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.18.53";
-      hash = "sha256-+2DnSpnBekGDBeXMjwGNrBFexnYmqQCc93LjDaseD/8=";
+      version = "6.18.54";
+      hash = "sha256-yD6dpnyQsAxwePJMIcZAi5cECFvH7xKoimcpAVYzGtI=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
