From: "Krit Dass" <dasskrit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cosmic-ext-applet-clipboard-manager: enable structured attributes
Date: Wed, 04 Mar 2026 21:33:34 +0000
Message-ID: <496706.patch.d56008996ae1@nixpkgs.nixlore.dev>
In-Reply-To: <496706@nixpkgs.nixlore.dev>
References: <496706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496706/commits/d56008996ae1f7383cbef498007ff78989122af4
X-GitHub-Login: kritdass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-ext-applet-clipboard-manager/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-ext-applet-clipboard-manager/package.nix b/pkgs/by-name/co/cosmic-ext-applet-clipboard-manager/package.nix
index 2e2c561f6678..1935843d60a0 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-clipboard-manager/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-clipboard-manager/package.nix
@@ -15,6 +15,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-ext-applet-clipboard-manager";
   version = "0-unstable-2026-03-04";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "cosmic-utils";
     repo = "clipboard-manager";
