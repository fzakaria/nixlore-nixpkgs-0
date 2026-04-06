From: "Nishimara" <59232119+Nishimara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia: modesetting doc fix
Date: Mon, 06 Apr 2026 02:09:31 +0000
Message-ID: <507144.patch.c4270ad8a338@nixpkgs.nixlore.dev>
In-Reply-To: <507144@nixpkgs.nixlore.dev>
References: <507144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507144/commits/c4270ad8a3383cf3420e147074e2759a23fb5400
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 7d0a53370008..1b90ac911840 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -122,7 +122,7 @@ in
           by default because it is not officially supported by NVIDIA and would not
           work with SLI.
 
-          Enabling this and using version 545 or newer of the proprietary NVIDIA
+          Enabling this and using version 535 or newer of the proprietary NVIDIA
           driver causes it to provide its own framebuffer device, which can cause
           Wayland compositors to work when they otherwise wouldn't.
         ''
