From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] cutee: use https for sources
Date: Wed, 04 Mar 2026 13:14:36 +0000
Message-ID: <496560.patch.91c679bc8b23@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560/commits/91c679bc8b235822cc58697e24c2cea0363f8e33
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/cu/cutee/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/cutee/package.nix b/pkgs/by-name/cu/cutee/package.nix
index f1c7223aa062..4d623832064c 100644
--- a/pkgs/by-name/cu/cutee/package.nix
+++ b/pkgs/by-name/cu/cutee/package.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.4.2";
 
   src = fetchurl {
-    url = "http://www.codesink.org/download/cutee-${finalAttrs.version}.tar.gz";
+    url = "https://www.codesink.org/download/cutee-${finalAttrs.version}.tar.gz";
     sha256 = "18bzvhzx8k24mpcim5669n3wg9hd0sfsxj8zjpbr24hywrlppgc2";
   };
 
