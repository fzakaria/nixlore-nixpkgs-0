From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/44] i3-layout-manager: switch to hash
Date: Wed, 18 Feb 2026 16:33:07 +0000
Message-ID: <491803.patch.1fdb1eefcbb5@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/1fdb1eefcbb53c1476da131d8f2ffc1e62502afd
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3-layout-manager/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/i3/i3-layout-manager/package.nix b/pkgs/by-name/i3/i3-layout-manager/package.nix
index a52de5e6bb54..09ada08d335e 100644
--- a/pkgs/by-name/i3/i3-layout-manager/package.nix
+++ b/pkgs/by-name/i3/i3-layout-manager/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
     owner = "klaxalk";
     repo = "i3-layout-manager";
     rev = "df54826bba351d8bcd7ebeaf26c07c713af7912c";
-    sha256 = "0ccvr43yp26fnh5d82cw7jcfq2sbxzzmdx2cp15bmxr8ixr8knc3";
+    hash = "sha256-g9mJco8o97pKuEz0Vv/vSwvsmDycCdQKtM6I6wfJmzE=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
