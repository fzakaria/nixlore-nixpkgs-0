From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 7.1.8 -> 7.1.9
Date: Thu, 20 Aug 2026 00:08:50 +0000
Message-ID: <554530.patch.aba11fc9ca91@nixpkgs.nixlore.dev>
In-Reply-To: <554530@nixpkgs.nixlore.dev>
References: <554530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554530/commits/aba11fc9ca919cbded42fcc248e571af90272533
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/7.1/ChangeLog-7.1.9-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/7.1.8-xanmod1..7.1.9-xanmod1?from_project_id=51590166

(cherry picked from commit ffd821cbfd32379f10152eff79097c9dcc69dd19)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 0181c06fd41a..456d1e4199e3 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "7.1.8";
-      hash = "sha256-4VqaaQ+BXVUY14W9XTZy7IESmLEB/Rbko4sFl10OmCA=";
+      version = "7.1.9";
+      hash = "sha256-CtI5ExbqLKer2H3YdT6SbTSJfIfRfdIYUHnf96PXGgk=";
     };
   };
 
