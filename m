From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fixup! nixos/stage-1: use inherit instead of broad with
Date: Fri, 05 Jun 2026 20:23:31 +0000
Message-ID: <528563.patch.65e38596cae4@nixpkgs.nixlore.dev>
In-Reply-To: <528563@nixpkgs.nixlore.dev>
References: <528563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528563/commits/65e38596cae43cdeeafe836c4ab0c36fbad4ff93
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 46c1b2e3d7e1..ffeadc2d1ac6 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -21,6 +21,7 @@ let
     concatStringsSep
     filter
     filterAttrs
+    forEach
     getBin
     hasPrefix
     hasSuffix
