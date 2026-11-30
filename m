From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/version: fix SUPPORT_END date for 26.11
Date: Mon, 30 Nov 2026 21:18:31 +0000
Message-ID: <595802.patch.42886cdb7220@nixpkgs.nixlore.dev>
In-Reply-To: <595802@nixpkgs.nixlore.dev>
References: <595802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595802/commits/42886cdb72206606826201150b4e7d3d4f8a48f4
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Mistake only present on 26.11
Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/misc/version.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
index 708aa286641f..13510da90a48 100644
--- a/nixos/modules/misc/version.nix
+++ b/nixos/modules/misc/version.nix
@@ -51,7 +51,7 @@ let
       ${optionalAttr isNixos "VENDOR_URL"} = "https://nixos.org/";
       ${optionalAttr isNixos "DOCUMENTATION_URL"} = "https://nixos.org/learn.html";
       ${optionalAttr isNixos "SUPPORT_URL"} = "https://nixos.org/community.html";
-      ${optionalAttr isNixos "SUPPORT_END"} = "2027-06-31";
+      ${optionalAttr isNixos "SUPPORT_END"} = "2027-06-30";
       ${optionalAttr isNixos "BUG_REPORT_URL"} = "https://github.com/NixOS/nixpkgs/issues";
       ${optionalAttr isNixos "ANSI_COLOR"} = "0;38;2;126;186;228";
       ${optionalAttr (config.system.image.id != null) "IMAGE_ID"} = config.system.image.id;
