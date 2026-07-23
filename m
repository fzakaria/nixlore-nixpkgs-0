From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.gibberish-detector: enable __structuredAttrs
Date: Thu, 23 Jul 2026 18:09:42 +0000
Message-ID: <544946.patch.0b07934e476a@nixpkgs.nixlore.dev>
In-Reply-To: <544946@nixpkgs.nixlore.dev>
References: <544946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544946/commits/0b07934e476acfcbfadf5f724920a324e926562d
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gibberish-detector/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/gibberish-detector/default.nix b/pkgs/development/python-modules/gibberish-detector/default.nix
index fbc36e15e528..9f9f04f2bf53 100644
--- a/pkgs/development/python-modules/gibberish-detector/default.nix
+++ b/pkgs/development/python-modules/gibberish-detector/default.nix
@@ -10,6 +10,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.1.1";
   format = "setuptools";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "domanchi";
     repo = "gibberish-detector";
