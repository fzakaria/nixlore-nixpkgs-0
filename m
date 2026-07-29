From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] nixos-vars: Improve the docs slightly
Date: Wed, 29 Jul 2026 18:51:37 +0000
Message-ID: <547171.patch.5e66c460cb65@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/5e66c460cb656c29f60655c5a69308d30b53991c
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
index ce6164442382..067d8ab0bb34 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
@@ -58,6 +58,12 @@ let
           space-separated or newline-separated pairs of: generator_name
           file_name.
 
+          If the backend supports multiple hosts, then this command should only
+          list the secrets owned by the current host. In particular, files
+          included in this command's output will be deleted by the
+          collect-garbage command, unless they appear in the user's generator
+          configuration.
+
           This script must not perform side effects.
         '';
 
