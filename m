From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastd-exporter: Use `hash` attribute in `fetchFromGitHub`
Date: Sun, 02 Nov 2025 14:13:18 +0000
Message-ID: <457810.patch.d5ad86fed690@nixpkgs.nixlore.dev>
In-Reply-To: <457810@nixpkgs.nixlore.dev>
References: <457810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457810/commits/d5ad86fed690a6baeea7eb91dc5418052e06b967
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sha256` shouldn't be used anymore. Use the `hash` attribute.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/fa/fastd-exporter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fastd-exporter/package.nix b/pkgs/by-name/fa/fastd-exporter/package.nix
index 229bb7ee2caf..df9a6ccfb567 100644
--- a/pkgs/by-name/fa/fastd-exporter/package.nix
+++ b/pkgs/by-name/fa/fastd-exporter/package.nix
@@ -12,7 +12,7 @@ buildGoModule {
     owner = "freifunk-darmstadt";
     repo = "fastd-exporter";
     rev = "374e4334af6661f4c91a3e83bf7ce071a2a72eca";
-    sha256 = "sha256-0oU4+9G19XP5qtGdcfMz08T04hjcoXX/O+FkaUPxzXE=";
+    hash = "sha256-0oU4+9G19XP5qtGdcfMz08T04hjcoXX/O+FkaUPxzXE=";
   };
 
   vendorHash = "sha256-r0W64dct6XWa9sIrzy0UdyoMw+kAq73Qc/QchmsYZkY=";
