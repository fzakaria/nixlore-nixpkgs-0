From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] net-tools: enable strictDeps
Date: Wed, 12 Aug 2026 18:07:00 +0000
Message-ID: <551975.patch.ab0b6d2c8204@nixpkgs.nixlore.dev>
In-Reply-To: <551975@nixpkgs.nixlore.dev>
References: <551975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551975/commits/ab0b6d2c82044a68c6d895d4b80a44016a9bb927
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/net-tools/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/net-tools/default.nix b/pkgs/os-specific/linux/net-tools/default.nix
index cad8c516b766..3916b6186501 100644
--- a/pkgs/os-specific/linux/net-tools/default.nix
+++ b/pkgs/os-specific/linux/net-tools/default.nix
@@ -44,6 +44,8 @@ stdenv.mkDerivation rec {
     "man"
   ];
 
+  strictDeps = true;
+
   meta = {
     homepage = "http://net-tools.sourceforge.net/";
     description = "Set of tools for controlling the network subsystem in Linux";
