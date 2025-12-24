From: "Malix | Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nvidia: blacklistedKernelModules add `nova_core`
Date: Wed, 24 Dec 2025 08:36:27 +0000
Message-ID: <473808.patch.7c85b4de9851@nixpkgs.nixlore.dev>
In-Reply-To: <473808@nixpkgs.nixlore.dev>
References: <473808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473808/commits/7c85b4de98514e0ca13a340144ffcf4547267425
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9560a8490da8e4e70e4ded62423c9ca6ea4b69df)
---
 nixos/modules/hardware/video/nvidia.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index e4d51cb7bfd4..51fd36dcec5a 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -350,6 +350,7 @@ in
           boot = {
             blacklistedKernelModules = [
               "nouveau"
+              "nova_core"
               "nvidiafb"
             ];
 
