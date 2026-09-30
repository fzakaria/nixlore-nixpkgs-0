From: "Markus Partheymueller" <markus.partheymueller@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] virtualbox: Add parthy to maintainer list
Date: Wed, 30 Sep 2026 08:53:22 +0000
Message-ID: <568541.patch.2b065b1b67ed@nixpkgs.nixlore.dev>
In-Reply-To: <568541@nixpkgs.nixlore.dev>
References: <568541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568541/commits/2b065b1b67ed08900df0f23eaff02d20aa35f756
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Primarily for issues regarding the KVM backend patch.
---
 pkgs/applications/virtualization/virtualbox/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index d3044d5e5ab4..85a19df2a503 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -415,6 +415,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.virtualbox.org/";
     maintainers = with lib.maintainers; [
       friedrichaltheide
+      parthy
     ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "VirtualBox";
