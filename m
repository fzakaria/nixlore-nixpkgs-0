From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozcdic-ut-place-names: 0-unstable-2026-10-02 -> 0-unstable-2026-11-03
Date: Fri, 27 Nov 2026 15:41:40 +0000
Message-ID: <594232.patch.0087bfb5ce01@nixpkgs.nixlore.dev>
In-Reply-To: <594232@nixpkgs.nixlore.dev>
References: <594232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594232/commits/0087bfb5ce01d71532ac081dad70b4abe590c0df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozcdic-ut-place-names/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mozcdic-ut-place-names/package.nix b/pkgs/by-name/mo/mozcdic-ut-place-names/package.nix
index ea6bd9b8563a..9cf90ba0d072 100644
--- a/pkgs/by-name/mo/mozcdic-ut-place-names/package.nix
+++ b/pkgs/by-name/mo/mozcdic-ut-place-names/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mozcdic-ut-place-names";
-  version = "0-unstable-2026-10-02";
+  version = "0-unstable-2026-11-03";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "mozcdic-ut-place-names";
-    rev = "98cf8e9d7731695a52e5bc72ed633933c71d1913";
-    hash = "sha256-NIeV5iSTSJE867VqtUlcbyegMHpszFuZwOkHQlhJdhM=";
+    rev = "7e2b4422837846ea2e78d1a34856d95001d5941a";
+    hash = "sha256-kS5FAiDUKTF9Vxu/rWiRxntKzMU83IL70qP3R427PDc=";
   };
 
   installPhase = ''
