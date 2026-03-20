From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] intel-oneapi.base: ignore new missing dependency libreadline.so.6
Date: Fri, 20 Mar 2026 22:07:15 +0000
Message-ID: <501780.patch.52accacfe161@nixpkgs.nixlore.dev>
In-Reply-To: <501780@nixpkgs.nixlore.dev>
References: <501780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501780/commits/52accacfe161ec00d5f2734fc01a69bdf52e0b8e
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/intel-oneapi/base.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/intel-oneapi/base.nix b/pkgs/development/libraries/intel-oneapi/base.nix
index c790dec0cb1a..5d4c6fc28e67 100644
--- a/pkgs/development/libraries/intel-oneapi/base.nix
+++ b/pkgs/development/libraries/intel-oneapi/base.nix
@@ -180,6 +180,7 @@ intel-oneapi.mkIntelOneApi (finalAttrs: {
     "libffi.so.6"
     "libgdbm.so.4"
     "libopencl-clang.so.14"
+    "libreadline.so.6"
   ];
 
   passthru.updateScript = intel-oneapi.mkUpdateScript {
