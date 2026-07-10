From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/immichframe: add jfly as maintainer
Date: Fri, 10 Jul 2026 09:01:12 +0000
Message-ID: <540256.patch.246189d433c7@nixpkgs.nixlore.dev>
In-Reply-To: <540256@nixpkgs.nixlore.dev>
References: <540256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540256/commits/246189d433c783c12440e1df45e7f7dd2b058e43
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/web-apps/immichframe.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/web-apps/immichframe.nix b/nixos/tests/web-apps/immichframe.nix
index 436965089eab..dff57b5c27c2 100644
--- a/nixos/tests/web-apps/immichframe.nix
+++ b/nixos/tests/web-apps/immichframe.nix
@@ -11,7 +11,10 @@ in
 {
   name = "immichframe";
 
-  meta.maintainers = with lib.maintainers; [ numinit ];
+  meta.maintainers = with lib.maintainers; [
+    numinit
+    jfly
+  ];
 
   enableOCR = true;
 
