From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.certipy: relax beautifulsoup4
Date: Sun, 12 Apr 2026 16:30:32 +0000
Message-ID: <509303.patch.11c097c1ff4b@nixpkgs.nixlore.dev>
In-Reply-To: <509303@nixpkgs.nixlore.dev>
References: <509303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509303/commits/11c097c1ff4b909ef04176c8405c14e6bb314107
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/certipy-ad/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/certipy-ad/default.nix b/pkgs/development/python-modules/certipy-ad/default.nix
index 3b40d72e20dc..20af5e0aa293 100644
--- a/pkgs/development/python-modules/certipy-ad/default.nix
+++ b/pkgs/development/python-modules/certipy-ad/default.nix
@@ -39,6 +39,7 @@ buildPythonPackage (finalAttrs: {
     "ldap3"
     "pycryptodome"
     "pyopenssl"
+    "beautifulsoup4"
   ];
 
   build-system = [ setuptools ];
