From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lvm2: 2.03.41 -> 2.03.43
Date: Wed, 14 Oct 2026 17:53:34 +0000
Message-ID: <574081.patch.1f802e5e80e4@nixpkgs.nixlore.dev>
In-Reply-To: <574081@nixpkgs.nixlore.dev>
References: <574081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574081/commits/1f802e5e80e4f5b6ed4ac9c95d70bc72ea6a50e2
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lvmteam/lvm2/releases/tag/v2_03_42
https://github.com/lvmteam/lvm2/releases/tag/v2_03_43
---
 pkgs/os-specific/linux/lvm2/2_03.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/lvm2/2_03.nix b/pkgs/os-specific/linux/lvm2/2_03.nix
index 83397f3b492e..519f01473a01 100644
--- a/pkgs/os-specific/linux/lvm2/2_03.nix
+++ b/pkgs/os-specific/linux/lvm2/2_03.nix
@@ -1,4 +1,4 @@
 import ./common.nix {
-  version = "2.03.41";
-  hash = "sha256-1YARuEXfjsE4FsoT6mw51Ms9A4zS19OHrN9Wga19Zjc=";
+  version = "2.03.43";
+  hash = "sha256-2H7A2skGHx+ljrztXGsTYMh9TFzXtFXcDr4dPwNpINc=";
 }
