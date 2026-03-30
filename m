From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] gst-thumbnailers: enable `strictDeps` and `__structuredAttrs`
Date: Mon, 30 Mar 2026 22:37:27 +0000
Message-ID: <505128.patch.142919df8ee4@nixpkgs.nixlore.dev>
In-Reply-To: <505128@nixpkgs.nixlore.dev>
References: <505128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505128/commits/142919df8ee4d4c86008982e64e5c503891faeb5
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gst-thumbnailers/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gs/gst-thumbnailers/package.nix b/pkgs/by-name/gs/gst-thumbnailers/package.nix
index 4b77b6526bbe..939c0567e5e3 100644
--- a/pkgs/by-name/gs/gst-thumbnailers/package.nix
+++ b/pkgs/by-name/gs/gst-thumbnailers/package.nix
@@ -56,6 +56,9 @@ stdenv.mkDerivation (finalAttrs: {
     glycin-loaders
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   doCheck = true;
 
   nativeCheckInputs = [
