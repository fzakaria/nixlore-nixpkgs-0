From: "fmbearmf" <77757734+fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python31{2,3}Packages.localstack-ext: fix build error
Date: Tue, 02 Sep 2025 00:23:44 +0000
Message-ID: <439380.patch.cb54c881c62b@nixpkgs.nixlore.dev>
In-Reply-To: <439380@nixpkgs.nixlore.dev>
References: <439380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439380/commits/cb54c881c62b4d040276162b1fa2255f7334a0ee
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/localstack-ext/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/localstack-ext/default.nix b/pkgs/development/python-modules/localstack-ext/default.nix
index 0973bccb4157..070c4ea0d9f5 100644
--- a/pkgs/development/python-modules/localstack-ext/default.nix
+++ b/pkgs/development/python-modules/localstack-ext/default.nix
@@ -9,6 +9,7 @@
   dnspython,
   plux,
   pyaes,
+  pyjwt,
   pyotp,
   python-jose,
   requests,
@@ -47,11 +48,12 @@ buildPythonPackage rec {
     dnspython
     plux
     pyaes
+    pyjwt
     pyotp
+    python-dateutil
     python-jose
     requests
     tabulate
-    python-dateutil
   ]
   ++ python-jose.optional-dependencies.cryptography;
 
