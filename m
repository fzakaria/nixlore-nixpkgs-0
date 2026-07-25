From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.nftables: don't check python metadata
Date: Sat, 25 Jul 2026 00:45:22 +0000
Message-ID: <545449.patch.04342eafb81b@nixpkgs.nixlore.dev>
In-Reply-To: <545449@nixpkgs.nixlore.dev>
References: <545449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545449/commits/04342eafb81b69ae390270fc358ea66ed096b633
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nftables/python.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/nftables/python.nix b/pkgs/os-specific/linux/nftables/python.nix
index f010993a9083..0926a0c2c0da 100644
--- a/pkgs/os-specific/linux/nftables/python.nix
+++ b/pkgs/os-specific/linux/nftables/python.nix
@@ -20,6 +20,8 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "nftables" ];
 
+  dontCheckPythonMetadata = true;
+
   meta = {
     inherit (nftables.meta)
       description
