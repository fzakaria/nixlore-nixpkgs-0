From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.18.52 -> 6.18.53
Date: Tue, 22 Sep 2026 21:17:40 +0000
Message-ID: <566008.patch.0dda12db3781@nixpkgs.nixlore.dev>
In-Reply-To: <566008@nixpkgs.nixlore.dev>
References: <566008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566008/commits/0dda12db378138344a5cd27e5c801873df60a81f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.53-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.52-xanmod1..6.18.53-xanmod1?from_project_id=51590166

(cherry picked from commit a5a49a32de71a9abe0bc85574d87ebe08c39a5db)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 81413bc04859..7385813c7f3e 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.18.52";
-      hash = "sha256-VbMijsO4Et7wYVXi2kBYt4ilnO87wrzRkje1BTv4c/U=";
+      version = "6.18.53";
+      hash = "sha256-+2DnSpnBekGDBeXMjwGNrBFexnYmqQCc93LjDaseD/8=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
