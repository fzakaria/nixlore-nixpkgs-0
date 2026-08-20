From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.os-prober: fix
Date: Thu, 20 Aug 2026 18:38:06 +0000
Message-ID: <554779.patch.5bf6dfb0e718@nixpkgs.nixlore.dev>
In-Reply-To: <554779@nixpkgs.nixlore.dev>
References: <554779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554779/commits/5bf6dfb0e7182e928cb21a53a8dc10afddda02f0
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/os-prober.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
index 1c26d7423a86..c1cb71dc75e4 100644
--- a/nixos/tests/os-prober.nix
+++ b/nixos/tests/os-prober.nix
@@ -99,9 +99,11 @@ import ./make-test-python.nix (
             desktop-file-utils
             docbook5
             docbook_xsl_ns
+            hello
             kbd.dev
             kmod.dev
             libarchive.dev
+            libcap-text-verifier
             libxml2.bin
             libxslt.bin
             nixos-artwork.wallpapers.simple-dark-gray-bottom
@@ -112,6 +114,7 @@ import ./make-test-python.nix (
             perlPackages.JSON
             perlPackages.ListCompare
             perlPackages.XMLLibXML
+            # make-options-doc/default.nix
             (python3.withPackages (p: [ p.mistune ]))
             shared-mime-info
             sudo
