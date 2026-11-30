From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale-gui: modernize
Date: Mon, 30 Nov 2026 16:31:44 +0000
Message-ID: <595656.patch.d7eb1b37661e@nixpkgs.nixlore.dev>
In-Reply-To: <595656@nixpkgs.nixlore.dev>
References: <595656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595656/commits/d7eb1b37661ef81a0b81ad9761b413f0383a6d73
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ta/tailscale-gui/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ta/tailscale-gui/package.nix b/pkgs/by-name/ta/tailscale-gui/package.nix
index 2bdeb434acbc..7549e7b95e13 100644
--- a/pkgs/by-name/ta/tailscale-gui/package.nix
+++ b/pkgs/by-name/ta/tailscale-gui/package.nix
@@ -16,6 +16,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tailscale-gui";
   version = "1.98.5";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "https://pkgs.tailscale.com/stable/Tailscale-${finalAttrs.version}-macos.pkg";
     hash = "sha256-r7e8aKNWaX1psI0a3sohTUv8xmUv8oebH/ndjeHLoVA=";
