From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.12.57 -> 6.12.58
Date: Fri, 14 Nov 2025 12:49:09 +0000
Message-ID: <461559.patch.2f271b621691@nixpkgs.nixlore.dev>
In-Reply-To: <461559@nixpkgs.nixlore.dev>
References: <461559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461559/commits/2f271b6216915bc2bc0c4ee00a5d0b919e8c41c3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.12/ChangeLog-6.12.58-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.12.57-xanmod1..6.12.58-xanmod1?from_project_id=51590166

(cherry picked from commit 953c92af3c995f621cdcf5f1d2e21f5332d84a0b)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 9cf6d4230021..bea237d5e308 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.12.57";
-      hash = "sha256-4TEz29I/GEvDXJd8WEMZAiPyKYbVl7gB8OCYr+bJm0Q=";
+      version = "6.12.58";
+      hash = "sha256-q++L+CxSfkUxA+rVe1O5F4XsJ8Io43EBEIBvFP+rq1Y=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
