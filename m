From: =?utf-8?q?Ren=C3=A9_Neumann?= <necoro@necoro.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feed2imap-go: Add myself as additional maintainer
Date: Fri, 07 Nov 2025 16:26:18 +0000
Message-ID: <459503.patch.c1a739cf2386@nixpkgs.nixlore.dev>
In-Reply-To: <459503@nixpkgs.nixlore.dev>
References: <459503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459503/commits/c1a739cf2386e7e0f7f990c35216fbff99add3de
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feed2imap-go/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/feed2imap-go/package.nix b/pkgs/by-name/fe/feed2imap-go/package.nix
index 1a889265cbfb..c8df95e713ac 100644
--- a/pkgs/by-name/fe/feed2imap-go/package.nix
+++ b/pkgs/by-name/fe/feed2imap-go/package.nix
@@ -34,6 +34,9 @@ buildGoModule rec {
     mainProgram = "feed2imap-go";
     homepage = "https://github.com/Necoro/feed2imap-go";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ nomeata ];
+    maintainers = with maintainers; [
+      nomeata
+      Necoro
+    ];
   };
 }
