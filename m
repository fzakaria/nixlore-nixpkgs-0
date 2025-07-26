From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sigslot: 1.2.2 -> 1.2.3
Date: Sat, 26 Jul 2025 14:08:22 +0000
Message-ID: <428610.patch.28b109902973@nixpkgs.nixlore.dev>
In-Reply-To: <428610@nixpkgs.nixlore.dev>
References: <428610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428610/commits/28b10990297355e25680b8b39afc97c6cc421405
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sigslot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sigslot/package.nix b/pkgs/by-name/si/sigslot/package.nix
index 244d56e91cc0..c1965ab37e3f 100644
--- a/pkgs/by-name/si/sigslot/package.nix
+++ b/pkgs/by-name/si/sigslot/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "sigslot";
-  version = "1.2.2";
+  version = "1.2.3";
 
   src = fetchFromGitHub {
     owner = "palacaze";
     repo = "sigslot";
     rev = "v${version}";
-    hash = "sha256-MKtVZLHp8UfXW8KJ3QjPMhxnt46xV+pA9NMqAX0iqiA=";
+    hash = "sha256-8JBZ6Xid/uAOfiPKgJKetpj/oBb8lRLPgjkMnrfTKaM=";
   };
 
   nativeBuildInputs = [ cmake ];
