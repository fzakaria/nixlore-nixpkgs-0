From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hardware.acpilight: improve the description
Date: Fri, 06 Mar 2026 07:50:43 +0000
Message-ID: <497125.patch.d9106a08b3a4@nixpkgs.nixlore.dev>
In-Reply-To: <497125@nixpkgs.nixlore.dev>
References: <497125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497125/commits/d9106a08b3a47db9eea80147428c7142f7337bb4
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clarify that it works without an X server and streamline the description.
---
 nixos/modules/hardware/acpilight.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/hardware/acpilight.nix b/nixos/modules/hardware/acpilight.nix
index 1b0f73d33a5a..e0f65bc7aed3 100644
--- a/nixos/modules/hardware/acpilight.nix
+++ b/nixos/modules/hardware/acpilight.nix
@@ -14,8 +14,8 @@ in
         default = false;
         type = lib.types.bool;
         description = ''
-          Enable acpilight.
-          This will allow brightness control via xbacklight from users in the video group
+          Whether to enable acpilight.
+          This will allow brightness control via the supplied xbacklight binary from users in the video group. Contrary to what the name suggests, this *will* work without a running X server.
         '';
       };
     };
