From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailutils: enable tests on darwin
Date: Mon, 03 Aug 2026 00:35:20 +0000
Message-ID: <548624.patch.7f0e8c372367@nixpkgs.nixlore.dev>
In-Reply-To: <548624@nixpkgs.nixlore.dev>
References: <548624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548624/commits/7f0e8c3723671ba0859a8b3dd7542e402797af13
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mailutils/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mailutils/package.nix b/pkgs/by-name/ma/mailutils/package.nix
index a25e02f06646..420b72b5ff02 100644
--- a/pkgs/by-name/ma/mailutils/package.nix
+++ b/pkgs/by-name/ma/mailutils/package.nix
@@ -123,7 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkpasswd
   ];
 
-  doCheck = !stdenv.hostPlatform.isDarwin; # ERROR: All 46 tests were run, 46 failed unexpectedly.
+  doCheck = true;
 
   meta = {
     description = "Rich and powerful protocol-independent mail framework";
