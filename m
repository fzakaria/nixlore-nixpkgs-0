From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/facter: do not run nix-shell with sudo
Date: Mon, 27 Apr 2026 13:35:33 +0000
Message-ID: <514029.patch.c722d594fb4c@nixpkgs.nixlore.dev>
In-Reply-To: <514029@nixpkgs.nixlore.dev>
References: <514029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514029/commits/c722d594fb4c2092c71f1cad0edd0acea5091b60
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/facter/facter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/facter/facter.md b/nixos/modules/hardware/facter/facter.md
index fac440d64970..cf4fc93703a7 100644
--- a/nixos/modules/hardware/facter/facter.md
+++ b/nixos/modules/hardware/facter/facter.md
@@ -14,7 +14,7 @@ and system settings.
 To generate a hardware report, run the following command as root on the target machine:
 
 ```console
-$ sudo nix-shell -p nixos-facter --run 'nixos-facter -o facter.json'
+$ nix-shell -p nixos-facter --run 'sudo nixos-facter -o facter.json'
 ```
 
 This scans your system and produces a JSON report containing:
