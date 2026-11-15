From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lprobe: 0.2.2 -> 0.2.3
Date: Sun, 15 Nov 2026 08:33:26 +0000
Message-ID: <588514.patch.5a3a4503c813@nixpkgs.nixlore.dev>
In-Reply-To: <588514@nixpkgs.nixlore.dev>
References: <588514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588514/commits/5a3a4503c813f4019eaa78875e274fc3ccf8a098
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lp/lprobe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lp/lprobe/package.nix b/pkgs/by-name/lp/lprobe/package.nix
index 21f32a26a2ec..3291be2f4819 100644
--- a/pkgs/by-name/lp/lprobe/package.nix
+++ b/pkgs/by-name/lp/lprobe/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "lprobe";
-  version = "0.2.2";
+  version = "0.2.3";
 
   src = fetchFromGitHub {
     owner = "fivexl";
     repo = "lprobe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7wDVITM+1CJzXElmJ1W2E4FO+cYBcmuKCJWU42EvgoI=";
+    hash = "sha256-Opa2AkUA5/iogg4bJy7o3ZCOZmAqKgW6KqG/Kn4eS9o=";
   };
 
-  vendorHash = "sha256-v8U8RrHh7wInpHF7edXif92PYUDE898vYSzb6M05E4Y=";
+  vendorHash = "sha256-H/el8zj3uUIkSXKHPD0RqAaaGPTH++NXd5dKpzUSHFQ=";
 
   buildInputs = [
     libpcap
