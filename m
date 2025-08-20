From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] platformio: add more dependencies
Date: Wed, 20 Aug 2025 15:01:12 +0000
Message-ID: <435292.patch.3e3263a580b5@nixpkgs.nixlore.dev>
In-Reply-To: <435292@nixpkgs.nixlore.dev>
References: <435292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435292/commits/3e3263a580b51122ec3be103ba984dc0af3ccdf5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/platformio/core.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/embedded/platformio/core.nix b/pkgs/development/embedded/platformio/core.nix
index 541c119f3051..f0afbb6b5642 100644
--- a/pkgs/development/embedded/platformio/core.nix
+++ b/pkgs/development/embedded/platformio/core.nix
@@ -72,6 +72,7 @@ buildPythonApplication rec {
     click
     click-completion
     colorama
+    esp-idf-size
     git
     intelhex
     lockfile
@@ -81,6 +82,7 @@ buildPythonApplication rec {
     pyserial
     pyyaml
     requests
+    rich-click
     semantic-version
     setuptools
     spdx-license-list-data.json
