From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/26] freebsd.devd: build sound and acpi
Date: Fri, 06 Mar 2026 20:16:22 +0000
Message-ID: <497339.patch.41e01ae7d555@nixpkgs.nixlore.dev>
In-Reply-To: <497339@nixpkgs.nixlore.dev>
References: <497339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497339/commits/41e01ae7d55526af997bedb247f8483b67059bdb
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Audrey Dutcher <audrey@rhelmot.io>
---
 pkgs/os-specific/bsd/freebsd/pkgs/devd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/devd.nix b/pkgs/os-specific/bsd/freebsd/pkgs/devd.nix
index 243a7c577748..13fe09e8a12b 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/devd.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/devd.nix
@@ -28,6 +28,8 @@ mkDerivation {
 
   MK_TESTS = "no";
   MK_AUTOFS = "yes";
+  MK_ACPI = "yes";
+  MK_SOUND = "yes";
   MK_BLUETOOTH = "yes";
   MK_HYPERV = "yes";
   MK_USB = "yes";
