From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conky: 1.25.3 -> 1.25.5
Date: Tue, 27 Oct 2026 01:48:11 +0000
Message-ID: <579482.patch.01eabe95a23e@nixpkgs.nixlore.dev>
In-Reply-To: <579482@nixpkgs.nixlore.dev>
References: <579482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579482/commits/01eabe95a23eadbe50270ae242a42d97df774c04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/conky/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
index 3c164a706aef..cefba11fd847 100644
--- a/pkgs/os-specific/linux/conky/default.nix
+++ b/pkgs/os-specific/linux/conky/default.nix
@@ -94,13 +94,13 @@ assert extrasSupport -> python3 != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "conky";
-  version = "1.25.3";
+  version = "1.25.5";
 
   src = fetchFromGitHub {
     owner = "brndnmtthws";
     repo = "conky";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/8//pgnn1IKlyc6UXVZPXeA5THZu4oo9ktIGpvt+hUY=";
+    hash = "sha256-hcALqCI5rJyDgbbYXw3ndzr3smKktvHmj2s8ubYAbkI=";
   };
 
   # pkg-config doesn't detect wayland-scanner in cross-compilation for some reason
