From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/soju: add `h7x4` as maintainer
Date: Fri, 21 Aug 2026 19:16:52 +0000
Message-ID: <555170.patch.5e3119e69fb7@nixpkgs.nixlore.dev>
In-Reply-To: <555170@nixpkgs.nixlore.dev>
References: <555170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555170/commits/5e3119e69fb7be9f8ac3069dfa3cfa72a22df97f
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/soju.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/soju.nix b/nixos/tests/soju.nix
index f7e156e8e2c7..ae21a2e2ad92 100644
--- a/nixos/tests/soju.nix
+++ b/nixos/tests/soju.nix
@@ -15,7 +15,7 @@ let
 in
 {
   name = "soju";
-  meta.maintainers = [ ];
+  meta.maintainers = with lib.maintainers; [ h7x4 ];
 
   containers = {
     client =
