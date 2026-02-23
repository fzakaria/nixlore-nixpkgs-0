From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos-install-tools: fix nixos-install-help test
Date: Mon, 23 Feb 2026 07:11:13 +0000
Message-ID: <493229.patch.bdd34aca82cd@nixpkgs.nixlore.dev>
In-Reply-To: <493229@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229/commits/bdd34aca82cd3a6c14b4f29dd7cae02b26697a63
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-install-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-install-tools/package.nix b/pkgs/by-name/ni/nixos-install-tools/package.nix
index 03be3c9ea39b..98588f4abc54 100644
--- a/pkgs/by-name/ni/nixos-install-tools/package.nix
+++ b/pkgs/by-name/ni/nixos-install-tools/package.nix
@@ -56,9 +56,9 @@ in
           '';
         }
         ''
-          nixos-install --help | grep -F 'NixOS Reference Pages'
+          nixos-install --help | grep -F "System Manager's Manual"
           nixos-install --help | grep -F 'configuration.nix'
-          nixos-generate-config --help | grep -F 'NixOS Reference Pages'
+          nixos-generate-config --help | grep -F "System Manager's Manual"
           nixos-generate-config --help | grep -F 'hardware-configuration.nix'
 
           # FIXME: Tries to call unshare, which it must not do for --help
