From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbpf: 1.7.0 -> 1.8.0
Date: Mon, 05 Oct 2026 21:45:24 +0000
Message-ID: <570639.patch.ef8bfc4526a7@nixpkgs.nixlore.dev>
In-Reply-To: <570639@nixpkgs.nixlore.dev>
References: <570639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570639/commits/ef8bfc4526a79e8e246399646e493107a738f51d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/libbpf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/libbpf/default.nix b/pkgs/os-specific/linux/libbpf/default.nix
index 112c17582eae..6e6d4756f8b4 100644
--- a/pkgs/os-specific/linux/libbpf/default.nix
+++ b/pkgs/os-specific/linux/libbpf/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libbpf";
-  version = "1.7.0";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "libbpf";
     repo = "libbpf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F92msxkYp4yZA3qUoSwS5GKUhcEO6DrYNln7w6U+jt0=";
+    hash = "sha256-8zUtva+sg88CVyOp7LK3uDLZdggDZkd75LbS6x6BkV0=";
   };
 
   nativeBuildInputs = [ pkg-config ];
