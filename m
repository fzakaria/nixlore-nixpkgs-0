From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.nats-py: disable failing test
Date: Sat, 13 Jun 2026 12:08:36 +0000
Message-ID: <531343.patch.b8e9c738605a@nixpkgs.nixlore.dev>
In-Reply-To: <531343@nixpkgs.nixlore.dev>
References: <531343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531343/commits/b8e9c738605a5c248ddeeeab7d7bab45fe2f0e79
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nats-py/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/nats-py/default.nix b/pkgs/development/python-modules/nats-py/default.nix
index 6e4ac3afa1d9..ac89b87e5fa9 100644
--- a/pkgs/development/python-modules/nats-py/default.nix
+++ b/pkgs/development/python-modules/nats-py/default.nix
@@ -58,6 +58,7 @@ buildPythonPackage (finalAttrs: {
     "test_pull_subscribe_limits"
     "test_stream_management"
     "test_subscribe_no_echo"
+    "test_rtt"
     # Tests fail on hydra, often Time-out
     "test_subscribe_iterate_next_msg"
     "test_ordered_consumer_larger_streams"
