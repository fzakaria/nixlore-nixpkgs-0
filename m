From: "Ian Kilgore" <iank@iank.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] liquid-dsp: add iank as maintainer
Date: Fri, 03 Jul 2026 06:15:54 +0000
Message-ID: <538038.patch.2785b3a3b9d2@nixpkgs.nixlore.dev>
In-Reply-To: <538038@nixpkgs.nixlore.dev>
References: <538038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538038/commits/2785b3a3b9d2f4a927835367bb9b58578a751287
X-GitHub-Login: iank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/liquid-dsp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/liquid-dsp/default.nix b/pkgs/development/libraries/liquid-dsp/default.nix
index d3319c2af117..c13ee64b5119 100644
--- a/pkgs/development/libraries/liquid-dsp/default.nix
+++ b/pkgs/development/libraries/liquid-dsp/default.nix
@@ -43,5 +43,6 @@ stdenv.mkDerivation rec {
     description = "Digital signal processing library for software-defined radios";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ iank ];
   };
 }
