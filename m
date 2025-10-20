From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linuxKernel.kernels.linux_zen: 6.17.2 -> 6.17.5
Date: Mon, 20 Oct 2025 13:35:33 +0000
Message-ID: <453868.patch.b066cd16a8e9@nixpkgs.nixlore.dev>
In-Reply-To: <453868@nixpkgs.nixlore.dev>
References: <453868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453868/commits/b066cd16a8e908b43a401a75ddde26ac47eb8fab
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index 6023aff110f2..008b5061dec3 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -16,9 +16,9 @@ let
   variants = {
     # ./update-zen.py zen
     zen = {
-      version = "6.17.2"; # zen
+      version = "6.17.5"; # zen
       suffix = "zen1"; # zen
-      hash = "sha256-GZgCp4iPYrlqA08TKf139AKIq26b2ZjGPtN+Iw7qYHU="; # zen
+      hash = "sha256-2JWX+0J6jAfoApkUzyYSS15glBh8SGNIL32ivoozFFU="; # zen
       isLqx = false;
     };
     # ./update-zen.py lqx
