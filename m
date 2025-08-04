From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixosTests.sing-box: add prince213 to maintainers
Date: Mon, 04 Aug 2025 06:07:04 +0000
Message-ID: <430835.patch.cfea340786d0@nixpkgs.nixlore.dev>
In-Reply-To: <430835@nixpkgs.nixlore.dev>
References: <430835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430835/commits/cfea340786d003721290b680d8b6ac1d6bf8cb8c
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/sing-box.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/sing-box.nix b/nixos/tests/sing-box.nix
index 8e48031d1224..33720d08f673 100644
--- a/nixos/tests/sing-box.nix
+++ b/nixos/tests/sing-box.nix
@@ -111,7 +111,10 @@ in
   name = "sing-box";
 
   meta = {
-    maintainers = with lib.maintainers; [ nickcao ];
+    maintainers = with lib.maintainers; [
+      nickcao
+      prince213
+    ];
   };
 
   nodes = {
