From: "kenis" <1836362346@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: add x86_64-darwin support
Date: Sat, 11 Jul 2026 10:50:35 +0000
Message-ID: <540704.patch.38e97aaeaa54@nixpkgs.nixlore.dev>
In-Reply-To: <540704@nixpkgs.nixlore.dev>
References: <540704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540704/commits/38e97aaeaa5428e224cfd35ddcbe94ef5b4cc749
X-GitHub-Login: kenis1108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 4704804e5ae8..4dee75709cf5 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -191,6 +191,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       "aarch64-linux"
       "x86_64-linux"
       "aarch64-darwin"
+      "x86_64-darwin"
     ];
     mainProgram = "opencode";
   };
