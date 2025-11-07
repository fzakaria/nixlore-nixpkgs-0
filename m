From: "Athyfr" <athyfr@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update limine-install.py
Date: Fri, 07 Nov 2025 02:08:55 +0000
Message-ID: <459335.patch.34f23e07563d@nixpkgs.nixlore.dev>
In-Reply-To: <459335@nixpkgs.nixlore.dev>
References: <459335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459335/commits/34f23e07563d5a5800607bb5052c084df7f60c80
X-GitHub-Login: athyfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed `graphics: yes` from config file; not needed
---
 nixos/modules/system/boot/loader/limine/limine-install.py | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index a64f34eaefc3..57c935d817d2 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -460,7 +460,6 @@ def install_bootloader() -> None:
         timeout: {timeout}
         editor_enabled: {editor_enabled}
         hash_mismatch_panic: {hash_mismatch_panic}
-        graphics: yes
         default_entry: {3 if len(last_gen_boot_spec.specialisations.items()) > 0 else 2}
     ''')
 
