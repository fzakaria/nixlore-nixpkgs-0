From: "icynstant" <127024748+icynstant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update zapret2.nix
Date: Mon, 19 Oct 2026 08:13:42 +0000
Message-ID: <575875.patch.68504a4cfb72@nixpkgs.nixlore.dev>
In-Reply-To: <575875@nixpkgs.nixlore.dev>
References: <575875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575875/commits/68504a4cfb7227c309ca0215dde80676aea6923f
X-GitHub-Login: icynstant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix an explanation, source is author of zapret2.

https://github.com/bol-van/zapret2/discussions/330#discussioncomment-19034688
---
 nixos/modules/services/networking/zapret2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/zapret2.nix b/nixos/modules/services/networking/zapret2.nix
index 4bf88e4ecb74..ec05bcfdf796 100644
--- a/nixos/modules/services/networking/zapret2.nix
+++ b/nixos/modules/services/networking/zapret2.nix
@@ -132,7 +132,7 @@ let
               defaultText = "/var/lib/zapret2/‹name›-hosts.txt";
               description = ''
                 The file where the automatic host list is saved. This path must
-                be writable by the user Zapret2 runs as (by default, it uses a
+                be readable by the user Zapret2 runs as (by default, it uses a
                 dynamic user, so it should generally be in
                 {file}`/var/lib/zapret2`).
               '';
