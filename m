From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] spirv-llvm-translator: add llvm 20 support
Date: Fri, 08 Aug 2025 13:38:22 +0000
Message-ID: <432015.patch.129b804005ca@nixpkgs.nixlore.dev>
In-Reply-To: <432015@nixpkgs.nixlore.dev>
References: <432015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432015/commits/129b804005ca320f551b086a7ec592cb8272dc7e
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spirv-llvm-translator/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sp/spirv-llvm-translator/package.nix b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
index 58774bb5fe64..012f1b801ee6 100644
--- a/pkgs/by-name/sp/spirv-llvm-translator/package.nix
+++ b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
@@ -23,6 +23,11 @@ let
       rev = "v${version}";
       hash = "sha256-kk8BbPl/UBW1gaO/cuOQ9OsiNTEk0TkvRDLKUAh6exk=";
     };
+    "20" = rec {
+      version = "20.1.5";
+      rev = "v${version}";
+      hash = "sha256-GdlC/Vl61nTNdua2s+CW2YOvkSKK6MNOvBc/393iths=";
+    };
     "19" = rec {
       version = "19.1.6";
       rev = "v${version}";
