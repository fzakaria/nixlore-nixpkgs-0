From: "Zachary Arnaise" <121795280+zacharyarnaise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tilt: add zacharyarnaise as maintainer
Date: Fri, 07 Nov 2025 22:55:38 +0000
Message-ID: <459607.patch.8f4ef02d923c@nixpkgs.nixlore.dev>
In-Reply-To: <459607@nixpkgs.nixlore.dev>
References: <459607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459607/commits/8f4ef02d923cc4fefbd6b713ee26a246473192bf
X-GitHub-Login: zacharyarnaise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tilt/binary.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tilt/binary.nix b/pkgs/by-name/ti/tilt/binary.nix
index 5035423def89..e0db9c04765c 100644
--- a/pkgs/by-name/ti/tilt/binary.nix
+++ b/pkgs/by-name/ti/tilt/binary.nix
@@ -42,6 +42,9 @@ buildGoModule rec {
     mainProgram = "tilt";
     homepage = "https://tilt.dev/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ anton-dessiatov ];
+    maintainers = with lib.maintainers; [
+      anton-dessiatov
+      zacharyarnaise
+    ];
   };
 }
