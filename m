From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] jackett: modernize
Date: Sat, 08 Nov 2025 02:36:01 +0000
Message-ID: <459641.patch.138ac3a28120@nixpkgs.nixlore.dev>
In-Reply-To: <459641@nixpkgs.nixlore.dev>
References: <459641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459641/commits/138ac3a28120ec45ca19a2edcc20ca58496d5d9d
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/sponge.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/shells/fish/plugins/sponge.nix b/pkgs/shells/fish/plugins/sponge.nix
index 9375079d7a53..ad6a9b088b58 100644
--- a/pkgs/shells/fish/plugins/sponge.nix
+++ b/pkgs/shells/fish/plugins/sponge.nix
@@ -10,15 +10,15 @@ buildFishPlugin rec {
 
   src = fetchFromGitHub {
     owner = "meaningful-ooo";
-    repo = pname;
+    repo = "sponge";
     rev = version;
     sha256 = "sha256-MdcZUDRtNJdiyo2l9o5ma7nAX84xEJbGFhAVhK+Zm1w=";
   };
 
-  meta = with lib; {
+  meta = {
     description = "Keeps your fish shell history clean from typos, incorrectly used commands and everything you don't want to store due to privacy reasons";
     homepage = "https://github.com/meaningful-ooo/sponge";
-    license = licenses.mit;
-    maintainers = with maintainers; [ quantenzitrone ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ quantenzitrone ];
   };
 }
