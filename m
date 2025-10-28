From: =?utf-8?q?Lo=C3=AFs_Postula?= <lois@postu.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updatecli: add loispostula to maintainers
Date: Tue, 28 Oct 2025 12:26:29 +0000
Message-ID: <456438.patch.a66dbde881dc@nixpkgs.nixlore.dev>
In-Reply-To: <456438@nixpkgs.nixlore.dev>
References: <456438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456438/commits/a66dbde881dc3b7f34a2ec92c1c5ff0e7d0553ce
X-GitHub-Login: loispostula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/updatecli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/up/updatecli/package.nix b/pkgs/by-name/up/updatecli/package.nix
index cfb0fa161a36..9770640704c8 100644
--- a/pkgs/by-name/up/updatecli/package.nix
+++ b/pkgs/by-name/up/updatecli/package.nix
@@ -65,6 +65,9 @@ buildGoModule rec {
     changelog = "https://github.com/updatecli/updatecli/releases/tag/${src.rev}";
     license = licenses.asl20;
     mainProgram = "updatecli";
-    maintainers = with maintainers; [ croissong ];
+    maintainers = with maintainers; [
+      croissong
+      lpostula
+    ];
   };
 }
