From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mdcat: add giomf as maintainer
Date: Mon, 21 Sep 2026 13:53:23 +0000
Message-ID: <565559.patch.23af614c3901@nixpkgs.nixlore.dev>
In-Reply-To: <565559@nixpkgs.nixlore.dev>
References: <565559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565559/commits/23af614c39014ca4d05f85c5212757d096c19137
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/mdcat/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/text/mdcat/default.nix b/pkgs/tools/text/mdcat/default.nix
index 941f65a84f76..ce735b17f17b 100644
--- a/pkgs/tools/text/mdcat/default.nix
+++ b/pkgs/tools/text/mdcat/default.nix
@@ -69,6 +69,9 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/swsnr/mdcat";
     changelog = "https://github.com/swsnr/mdcat/releases/tag/mdcat-${version}";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    maintainers = with lib.maintainers; [
+      SuperSandro2000
+      giomf
+    ];
   };
 }
