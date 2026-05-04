From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.atomicwrites: set license
Date: Mon, 04 May 2026 10:19:31 +0000
Message-ID: <516432.patch.5467414ec631@nixpkgs.nixlore.dev>
In-Reply-To: <516432@nixpkgs.nixlore.dev>
References: <516432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516432/commits/5467414ec631951fde647a16b5129bc89f763618
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/untitaker/python-atomicwrites/blob/master/LICENSE
---
 pkgs/development/python-modules/atomicwrites/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/atomicwrites/default.nix b/pkgs/development/python-modules/atomicwrites/default.nix
index 2aabd0107f53..7ff5c7719bd1 100644
--- a/pkgs/development/python-modules/atomicwrites/default.nix
+++ b/pkgs/development/python-modules/atomicwrites/default.nix
@@ -23,5 +23,6 @@ buildPythonPackage rec {
     description = "Atomic file writes on POSIX";
     homepage = "https://pypi.python.org/pypi/atomicwrites";
     maintainers = with lib.maintainers; [ matthiasbeyer ];
+    license = lib.licenses.mit;
   };
 }
