From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/hadoop.hbase: use provided `package`
Date: Tue, 14 Oct 2025 18:01:24 +0000
Message-ID: <452014.patch.803e4d566ff5@nixpkgs.nixlore.dev>
In-Reply-To: <452014@nixpkgs.nixlore.dev>
References: <452014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452014/commits/803e4d566ff510850dac200bf47a582634e9f764
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/hadoop/hbase.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/hadoop/hbase.nix b/nixos/tests/hadoop/hbase.nix
index f6eb1f7e759a..a69decda085a 100644
--- a/nixos/tests/hadoop/hbase.nix
+++ b/nixos/tests/hadoop/hbase.nix
@@ -1,8 +1,8 @@
 # Test a minimal hbase cluster
-{ pkgs, ... }:
+{ package, pkgs, ... }:
 import ../make-test-python.nix (
   {
-    hadoop ? pkgs.hadoop,
+    hadoop ? package,
     hbase ? pkgs.hbase,
     ...
   }:
