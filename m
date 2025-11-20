From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] oberon-risc-emu: unstable-2020-08-18 -> 2016.1-unstable-2020-08-18
Date: Thu, 20 Nov 2025 20:51:06 +0000
Message-ID: <463552.patch.df58e5d95dda@nixpkgs.nixlore.dev>
In-Reply-To: <463552@nixpkgs.nixlore.dev>
References: <463552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463552/commits/df58e5d95dda46c7b49079071905fd520b9cc7e3
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/oberon-risc-emu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ob/oberon-risc-emu/package.nix b/pkgs/by-name/ob/oberon-risc-emu/package.nix
index 92da529579a2..b947746eaf03 100644
--- a/pkgs/by-name/ob/oberon-risc-emu/package.nix
+++ b/pkgs/by-name/ob/oberon-risc-emu/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "oberon-risc-emu";
-  version = "unstable-2020-08-18";
+  version = "2016.1-unstable-2020-08-18";
 
   src = fetchFromGitHub {
     owner = "pdewacht";
