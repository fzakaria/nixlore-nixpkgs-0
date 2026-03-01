From: "luojiyin" <luojiyin@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] fix: typos partiton/sytemd in repart.nix
Date: Sun, 01 Mar 2026 06:02:34 +0000
Message-ID: <495442.patch.f4098f391538@nixpkgs.nixlore.dev>
In-Reply-To: <495442@nixpkgs.nixlore.dev>
References: <495442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495442/commits/f4098f391538701f88d38d9f9dcebd6217ab091b
X-GitHub-Login: luojiyin1987
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/image/repart.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
index 7f53c62fecbe..54f07eb8c48a 100644
--- a/nixos/modules/image/repart.nix
+++ b/nixos/modules/image/repart.nix
@@ -81,7 +81,7 @@ let
             SizeMaxBytes = "2G";
           };
           description = ''
-            Specify the repart options for a partiton as a structural setting.
+            Specify the repart options for a partition as a structural setting.
             See {manpage}`repart.d(5)`
             for all available options.
           '';
@@ -385,7 +385,7 @@ in
               defined for '${fileName}' is ${toString labelLength} characters long.
               The suggested maximum label length is ${toString suggestedMaxLabelLength}.
 
-              If you use sytemd-sysupdate style A/B updates, this might
+              If you use systemd-sysupdate style A/B updates, this might
               not leave enough space to increment the version number included in
               the label in a future release. For example, if your label is
               ${toString GPTMaxLabelLength} characters long (the maximum enforced by UEFI) and
