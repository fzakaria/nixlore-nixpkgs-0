From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] changedetection-io: add missing dependency playwright
Date: Sat, 10 Jan 2026 15:57:01 +0000
Message-ID: <478762.patch.980f6bfcf506@nixpkgs.nixlore.dev>
In-Reply-To: <478762@nixpkgs.nixlore.dev>
References: <478762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478762/commits/980f6bfcf5068cf4f76a92a839e4731b249b5662
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bc952b946e8d12e3ba71610b5b9d0681b1928bfa)
---
 pkgs/by-name/ch/changedetection-io/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ch/changedetection-io/package.nix b/pkgs/by-name/ch/changedetection-io/package.nix
index 51b30a9845ba..777fb073314b 100644
--- a/pkgs/by-name/ch/changedetection-io/package.nix
+++ b/pkgs/by-name/ch/changedetection-io/package.nix
@@ -57,6 +57,7 @@ python3.pkgs.buildPythonApplication rec {
       openpyxl
       paho-mqtt
       panzi-json-logic
+      playwright
       pluggy
       price-parser
       psutil
