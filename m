From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmtcp: 4.1.0 -> 4.1.1
Date: Mon, 11 May 2026 07:00:29 +0000
Message-ID: <518951.patch.56006de25a66@nixpkgs.nixlore.dev>
In-Reply-To: <518951@nixpkgs.nixlore.dev>
References: <518951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518951/commits/56006de25a660f0b8ff99c40e652fab7e9514ad4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmtcp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dm/dmtcp/package.nix b/pkgs/by-name/dm/dmtcp/package.nix
index 5f99f69deef5..0194f84ca859 100644
--- a/pkgs/by-name/dm/dmtcp/package.nix
+++ b/pkgs/by-name/dm/dmtcp/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dmtcp";
-  version = "4.1.0";
+  version = "4.1.1";
 
   src = fetchFromGitHub {
     owner = "dmtcp";
     repo = "dmtcp";
     tag = finalAttrs.version;
-    hash = "sha256-5laifZ/8oYJrNO5JOggCbPKmA9XiHEC79C/hk+0TdeQ=";
+    hash = "sha256-p+KvZM9/ZE4qRuRs7Ay3oJWl5eMdncig0li2ITVPsyA=";
   };
 
   dontDisableStatic = true;
