From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] egctl: 1.9.4 -> 1.10.0
Date: Mon, 30 Nov 2026 14:51:51 +0000
Message-ID: <595598.patch.1112d6952fb2@nixpkgs.nixlore.dev>
In-Reply-To: <595598@nixpkgs.nixlore.dev>
References: <595598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595598/commits/1112d6952fb26e5c847c098cb612e23ee466a005
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eg/egctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/eg/egctl/package.nix b/pkgs/by-name/eg/egctl/package.nix
index 478e4158c99a..5356a99e2961 100644
--- a/pkgs/by-name/eg/egctl/package.nix
+++ b/pkgs/by-name/eg/egctl/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "egctl";
-  version = "1.9.4";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "envoyproxy";
     repo = "gateway";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Jk5qwwpibYRLnRHnae6jyDWzKQhcUMMNRSdyTRRYKUE=";
+    hash = "sha256-qUH5vbW8N54LmUxV5VQE2/GL1L/b8l4pFdQHfvNy7q8=";
   };
 
-  vendorHash = "sha256-Hbb8w1HRrehUFkz8UKrNs3x9ZcBwGc9frnENj1VxmrM=";
+  vendorHash = "sha256-0yP72zcHkbWOCqK82R0St5it522wPzWD/lBh1QDQ9T4=";
   # Fix case-insensitive conflicts producing platform-dependent checksums
   # https://github.com/microsoft/go-mssqldb/issues/234
   proxyVendor = true;
