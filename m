From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.18.17 -> 6.18.18
Date: Mon, 16 Mar 2026 12:59:10 +0000
Message-ID: <500397.patch.3cd95392b6e1@nixpkgs.nixlore.dev>
In-Reply-To: <500397@nixpkgs.nixlore.dev>
References: <500397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500397/commits/3cd95392b6e1019f693b7182605cb606f5f9db32
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.18-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.17-xanmod1..6.18.18-xanmod1?from_project_id=51590166

(cherry picked from commit c15bd10f63655d6ee2c629579bd613f802113721)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index a30d849e4f8d..ad031157c2d6 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.18.17";
-      hash = "sha256-REUiyKNRDhpE0vRJb+PyBpOQem0oZrV+rbeLtkkJSTo=";
+      version = "6.18.18";
+      hash = "sha256-ynfFioeCP2kvuCE6swH6OmqbfVDGBGEDfCJjaUfZ9g4=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
