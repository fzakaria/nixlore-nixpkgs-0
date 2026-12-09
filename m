From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/victoriametrics: add maintainer
Date: Wed, 09 Dec 2026 03:39:39 +0000
Message-ID: <599683.patch.c248756a7cda@nixpkgs.nixlore.dev>
In-Reply-To: <599683@nixpkgs.nixlore.dev>
References: <599683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599683/commits/c248756a7cda187442ed8b079de8255f84502bd9
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/victoriametrics.nix       | 2 ++
 nixos/tests/victoriametrics/external-promscrape-config.nix | 1 +
 nixos/tests/victoriametrics/vmalert.nix                    | 1 +
 3 files changed, 4 insertions(+)

diff --git a/nixos/modules/services/databases/victoriametrics.nix b/nixos/modules/services/databases/victoriametrics.nix
index 3ff94c3d4b96..900f477b701f 100644
--- a/nixos/modules/services/databases/victoriametrics.nix
+++ b/nixos/modules/services/databases/victoriametrics.nix
@@ -32,6 +32,8 @@ let
       file;
 in
 {
+  meta.maintainers = [ lib.maintainers.zowoq ];
+
   options.services.victoriametrics = {
     enable = lib.mkOption {
       type = lib.types.bool;
diff --git a/nixos/tests/victoriametrics/external-promscrape-config.nix b/nixos/tests/victoriametrics/external-promscrape-config.nix
index 15b8c9bde157..aa9a823b7375 100644
--- a/nixos/tests/victoriametrics/external-promscrape-config.nix
+++ b/nixos/tests/victoriametrics/external-promscrape-config.nix
@@ -26,6 +26,7 @@ in
   meta = with lib.maintainers; {
     maintainers = [
       ryan4yin
+      zowoq
     ];
   };
 
diff --git a/nixos/tests/victoriametrics/vmalert.nix b/nixos/tests/victoriametrics/vmalert.nix
index 684b60d0a605..c782bb2ee51d 100644
--- a/nixos/tests/victoriametrics/vmalert.nix
+++ b/nixos/tests/victoriametrics/vmalert.nix
@@ -6,6 +6,7 @@
     maintainers = [
       yorickvp
       ryan4yin
+      zowoq
     ];
   };
 
