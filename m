From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pykerberos: set meta.homepage
Date: Tue, 11 Aug 2026 22:00:06 +0000
Message-ID: <551642.patch.9118c9c50e8d@nixpkgs.nixlore.dev>
In-Reply-To: <551642@nixpkgs.nixlore.dev>
References: <551642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551642/commits/9118c9c50e8d36160e38d04b63941b681db79c25
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykerberos/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pykerberos/default.nix b/pkgs/development/python-modules/pykerberos/default.nix
index c663e839fbd4..3c177c264bb7 100644
--- a/pkgs/development/python-modules/pykerberos/default.nix
+++ b/pkgs/development/python-modules/pykerberos/default.nix
@@ -29,6 +29,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "High-level interface to Kerberos";
+    homepage = "https://github.com/02strich/pykerberos";
     license = lib.licenses.asl20;
   };
 })
