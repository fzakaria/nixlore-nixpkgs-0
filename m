From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qownnotes: update UI tests
Date: Thu, 16 Apr 2026 06:24:26 +0000
Message-ID: <510493.patch.023b26322f5d@nixpkgs.nixlore.dev>
In-Reply-To: <510493@nixpkgs.nixlore.dev>
References: <510493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510493/commits/023b26322f5db62e7d44a22d9e48a64c2d85d5ab
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Patrizio Bekerle <patrizio@bekerle.com>
---
 nixos/tests/qownnotes.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/qownnotes.nix b/nixos/tests/qownnotes.nix
index 28ca9a949090..f7a787f3e056 100644
--- a/nixos/tests/qownnotes.nix
+++ b/nixos/tests/qownnotes.nix
@@ -50,7 +50,7 @@
           machine.wait_for_text("Note folder")
           machine.send_key("ret")
           machine.wait_for_console_text("Note path '/home/alice/Notes' was now created.")
-          machine.wait_for_text("Panel layout")
+          machine.wait_for_text("Layout preset")
           machine.send_key("ret")
           machine.wait_for_text("Nextcloud")
           machine.send_key("ret")
