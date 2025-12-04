From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qownnotes: fix tests
Date: Thu, 04 Dec 2025 12:46:51 +0000
Message-ID: <467822.patch.00b5822d8014@nixpkgs.nixlore.dev>
In-Reply-To: <467822@nixpkgs.nixlore.dev>
References: <467822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467822/commits/00b5822d8014d954ceed7fc6a3a28064bfaed1a5
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Patrizio Bekerle <patrizio@bekerle.com>
---
 nixos/tests/qownnotes.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/qownnotes.nix b/nixos/tests/qownnotes.nix
index aafdd080be70..28ca9a949090 100644
--- a/nixos/tests/qownnotes.nix
+++ b/nixos/tests/qownnotes.nix
@@ -55,8 +55,8 @@
           machine.wait_for_text("Nextcloud")
           machine.send_key("ret")
 
-          # OCR can't detect "App metric" anymore, so we will wait for another text
-          machine.wait_for_text("Open network settings")
+          # OCR can't detect "App metric" or "Open network settings" anymore, so we will wait for another text
+          machine.wait_for_text("usage data")
           machine.send_key("ret")
 
           # Doesn't work for non-root
