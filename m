From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xbyak: 7.36 -> 7.37
Date: Fri, 01 May 2026 21:33:55 +0000
Message-ID: <515622.patch.911c08f29146@nixpkgs.nixlore.dev>
In-Reply-To: <515622@nixpkgs.nixlore.dev>
References: <515622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515622/commits/911c08f291461170477888d70ab1770bdcc70bcb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xb/xbyak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xb/xbyak/package.nix b/pkgs/by-name/xb/xbyak/package.nix
index fc2f9d68ee18..dfa50316b1e9 100644
--- a/pkgs/by-name/xb/xbyak/package.nix
+++ b/pkgs/by-name/xb/xbyak/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xbyak";
-  version = "7.36";
+  version = "7.37";
 
   src = fetchFromGitHub {
     owner = "herumi";
     repo = "xbyak";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Mpo+T9zk6JE8HcwUg0hfUmQc/62tM2lmEoA5ElaLmnw=";
+    hash = "sha256-uiTqRYdeGflBIY3+4W/9LprOxfw2FA9yvcH4srvEWq8=";
   };
 
   nativeBuildInputs = [ cmake ];
