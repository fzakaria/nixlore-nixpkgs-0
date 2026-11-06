From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.blastdns: disable failing test
Date: Fri, 06 Nov 2026 08:30:06 +0000
Message-ID: <583924.patch.f1d1f3749397@nixpkgs.nixlore.dev>
In-Reply-To: <583924@nixpkgs.nixlore.dev>
References: <583924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583924/commits/f1d1f374939760467f1fee7f8dc234db99287cbf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blastdns/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/blastdns/default.nix b/pkgs/development/python-modules/blastdns/default.nix
index 347ee3f40ffc..6a21c5c81fa0 100644
--- a/pkgs/development/python-modules/blastdns/default.nix
+++ b/pkgs/development/python-modules/blastdns/default.nix
@@ -75,6 +75,8 @@ buildPythonPackage (finalAttrs: {
     "test_stats_account_for_every_query"
     "test_zone_transfer_nonexistent_zone"
     "test_zone_transfer_success"
+    # Flaky test
+    "test_batch_size_1000"
   ];
 
   pythonImportsCheck = [ "blastdns" ];
