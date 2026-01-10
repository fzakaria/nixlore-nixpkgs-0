From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.filelock: fix hash
Date: Sat, 10 Jan 2026 09:47:43 +0000
Message-ID: <478679.patch.dd1842031279@nixpkgs.nixlore.dev>
In-Reply-To: <478679@nixpkgs.nixlore.dev>
References: <478679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478679/commits/dd1842031279ac816230d51f21374128c3fbaba2
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: 25.05 only
---
 pkgs/development/python-modules/filelock/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/filelock/default.nix b/pkgs/development/python-modules/filelock/default.nix
index c3f9dfda2279..4aaa53326b9f 100644
--- a/pkgs/development/python-modules/filelock/default.nix
+++ b/pkgs/development/python-modules/filelock/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     # https://github.com/tox-dev/filelock/commit/4724d7f8c3393ec1f048c93933e6e3e6ec321f0e
     (fetchpatch {
       url = "https://github.com/tox-dev/filelock/commit/4724d7f8c3393ec1f048c93933e6e3e6ec321f0e.patch";
-      hash = "sha256-c46m/2f5KKhJ9zYlFauqZm64dCYU3Rivib6zIyt3EFM=";
+      hash = "sha256-oVXkAiIFCwXpAHkhJC1kFOMBOuXL3KZJVfYLqt24IzQ=";
     })
   ];
 
