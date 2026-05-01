From: "quasigod" <quasigod-io@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.certipy-ad: relax requests dep
Date: Fri, 01 May 2026 02:16:32 +0000
Message-ID: <515276.patch.d8609d60c0d9@nixpkgs.nixlore.dev>
In-Reply-To: <515276@nixpkgs.nixlore.dev>
References: <515276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515276/commits/d8609d60c0d9231e3b15b7d52bcfae6f26365501
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/certipy-ad/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/certipy-ad/default.nix b/pkgs/development/python-modules/certipy-ad/default.nix
index 20af5e0aa293..ca55da18c87c 100644
--- a/pkgs/development/python-modules/certipy-ad/default.nix
+++ b/pkgs/development/python-modules/certipy-ad/default.nix
@@ -40,6 +40,7 @@ buildPythonPackage (finalAttrs: {
     "pycryptodome"
     "pyopenssl"
     "beautifulsoup4"
+    "requests"
   ];
 
   build-system = [ setuptools ];
