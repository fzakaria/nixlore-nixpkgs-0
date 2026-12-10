From: "Alistair Pattison" <alistairpattison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale-gui: 1.104.7 -> 1.106.4
Date: Thu, 10 Dec 2026 16:34:39 +0000
Message-ID: <600407.patch.4bd54572e6ee@nixpkgs.nixlore.dev>
In-Reply-To: <600407@nixpkgs.nixlore.dev>
References: <600407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600407/commits/4bd54572e6eef1e49c4d178db37834f9b35084b1
X-GitHub-Login: alipatti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tailscale/tailscale/releases/tag/v1.106.4
Assisted-by: Claude Code (Claude Fable 5.2)
---
 pkgs/by-name/ta/tailscale-gui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale-gui/package.nix b/pkgs/by-name/ta/tailscale-gui/package.nix
index a5a8dd16196e..5ffa70e91895 100644
--- a/pkgs/by-name/ta/tailscale-gui/package.nix
+++ b/pkgs/by-name/ta/tailscale-gui/package.nix
@@ -15,14 +15,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tailscale-gui";
-  version = "1.104.7";
+  version = "1.106.4";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://pkgs.tailscale.com/stable/Tailscale-${finalAttrs.version}-macos.pkg";
-    hash = "sha256-Dsq2DgmNMfnL0zSGdHQpPcCJeBVGZdp1w/P+H4IV1uc=";
+    hash = "sha256-Doq27ioArDJj47j9SqTjf6wt2g6/SYm2nj2vLhZRjBI=";
   };
 
   dontUnpack = true;
