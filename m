From: "Lorenzo Rizzotti" <lorenzo.rizzotti@neuralink.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nvidiaPackages.dc_580: fix fabricmanager hash
Date: Thu, 03 Dec 2026 07:41:18 +0000
Message-ID: <596941.patch.62a26771e52b@nixpkgs.nixlore.dev>
In-Reply-To: <596941@nixpkgs.nixlore.dev>
References: <596941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596941/commits/62a26771e52bca7e1cb648198964707e30c12755
X-GitHub-Login: Dreaming-Codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor (claude-opus-5-5)
---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index d26d0a9b27eb..8b5db6a77ebf 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -99,7 +99,7 @@ rec {
     url = "https://us.download.nvidia.com/tesla/${version}/NVIDIA-Linux-x86_64-${version}.run";
     sha256_64bit = "sha256-CqsFGNtTz3PEEtx/MrvIUMqV6DnYkj0N5L/0LByRac4=";
     persistencedSha256 = "sha256-s7nI5BlnUwwPVoDjdete6B2wjDcoVgDd0UK9aZBrk00=";
-    fabricmanagerSha256 = "sha256-94iScxCicvykcMzhBPnfdCJembwh/JOpi6xN4VZyihE=";
+    fabricmanagerSha256 = "sha256-vPpghqaneD4EpmU5MYVVgyVyXLmRfS/scHwuLvr1rQQ=";
     openSha256 = "sha256-vCC4RST8aILkEgmM9i29UEyLORLQ5eRvX2LgNypsO4U=";
     useSettings = false;
     usePersistenced = true;
