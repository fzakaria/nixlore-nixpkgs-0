From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kserve: add missing dependency pyasn
Date: Wed, 06 May 2026 06:17:42 +0000
Message-ID: <517145.patch.d574085e8d98@nixpkgs.nixlore.dev>
In-Reply-To: <517145@nixpkgs.nixlore.dev>
References: <517145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517145/commits/d574085e8d98ba856dd5e025a4ed22df1a912ef8
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kserve/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/kserve/default.nix b/pkgs/development/python-modules/kserve/default.nix
index e0503d4b0f23..d7c336cb68fa 100644
--- a/pkgs/development/python-modules/kserve/default.nix
+++ b/pkgs/development/python-modules/kserve/default.nix
@@ -24,6 +24,7 @@
   prometheus-client,
   protobuf,
   psutil,
+  pyasn,
   pydantic,
   python-dateutil,
   python-multipart,
@@ -106,6 +107,7 @@ buildPythonPackage (finalAttrs: {
     prometheus-client
     protobuf
     psutil
+    pyasn
     pydantic
     python-dateutil
     python-multipart
