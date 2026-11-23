From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: remove tools_128bit_types patch
Date: Mon, 23 Nov 2026 21:41:27 +0000
Message-ID: <592284.patch.77b12d25f7e3@nixpkgs.nixlore.dev>
In-Reply-To: <592284@nixpkgs.nixlore.dev>
References: <592284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592284/commits/77b12d25f7e37bcfc456040b7a6f2c477b157790
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not used by any kernel
---
 pkgs/os-specific/linux/kernel/patches.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index d2271a4a1e9f..12cf001b6503 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -32,13 +32,4 @@
     name = "c23-compat-libbpf";
     patch = ./C23-compat-6.1.patch;
   };
-
-  tools_128bit_types = rec {
-    name = "tools-add-128-bit-integer-types-for-aarch64";
-    patch = fetchpatch {
-      name = name + ".patch";
-      url = "https://github.com/torvalds/linux/commit/10a47fb67340bca274276faf855d7d460afd9a7a.patch";
-      hash = "sha256-w6ZnvodW2kS3bqtZVvVN5qDt1Zc7fJvnywki3MBsER0=";
-    };
-  };
 }
