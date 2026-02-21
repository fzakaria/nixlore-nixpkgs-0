From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_xanmod: disable nixpkgs-update
Date: Sat, 21 Feb 2026 02:41:57 +0000
Message-ID: <492651.patch.85f4b5f7a996@nixpkgs.nixlore.dev>
In-Reply-To: <492651@nixpkgs.nixlore.dev>
References: <492651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492651/commits/85f4b5f7a996eb98dfca74fbf09df0a10e2b997b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 4fb0f9ac8345..b74a494634b8 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -26,6 +26,8 @@ let
     };
   };
 
+  # nixpkgs-update: no auto update
+
   xanmodKernelFor =
     {
       version,
