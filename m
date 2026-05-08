From: "Garklein" <garklein97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/exwm: fix example
Date: Fri, 08 May 2026 12:37:25 +0000
Message-ID: <518044.patch.fcb22b03a0dd@nixpkgs.nixlore.dev>
In-Reply-To: <518044@nixpkgs.nixlore.dev>
References: <518044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518044/commits/fcb22b03a0dd2dd71b41fb980993ee6bc20f73f5
X-GitHub-Login: Garklein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the example packages was named incorrectly.
---
 nixos/modules/services/x11/window-managers/exwm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/window-managers/exwm.nix b/nixos/modules/services/x11/window-managers/exwm.nix
index f6a52ea808e3..a99e882a884a 100644
--- a/nixos/modules/services/x11/window-managers/exwm.nix
+++ b/nixos/modules/services/x11/window-managers/exwm.nix
@@ -50,7 +50,7 @@ in
           epkgs: [
             epkgs.emms
             epkgs.magit
-            epkgs.proofgeneral
+            epkgs.proof-general
           ]
         '';
         description = ''
