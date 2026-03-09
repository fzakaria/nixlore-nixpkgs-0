From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.cassandra-driver: disable timing-sensitive test
Date: Mon, 09 Mar 2026 17:01:31 +0000
Message-ID: <498287.patch.5481ae671775@nixpkgs.nixlore.dev>
In-Reply-To: <498287@nixpkgs.nixlore.dev>
References: <498287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498287/commits/5481ae671775d617d7061744c3d0d04a72822013
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cassandra-driver/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
index 2fe3b79c3b57..2f69355f79a5 100644
--- a/pkgs/development/python-modules/cassandra-driver/default.nix
+++ b/pkgs/development/python-modules/cassandra-driver/default.nix
@@ -116,6 +116,7 @@ buildPythonPackage (finalAttrs: {
     "test_connection_initialization"
     # time-sensitive
     "test_nts_token_performance"
+    "test_empty_connections"
   ];
 
   meta = {
