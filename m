From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platformio: fix missing pyparsing
Date: Tue, 28 Oct 2025 21:16:06 +0000
Message-ID: <456587.patch.6c9fbdf5f215@nixpkgs.nixlore.dev>
In-Reply-To: <456587@nixpkgs.nixlore.dev>
References: <456587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456587/commits/6c9fbdf5f21516f0a72ed1b668aaf49e2822f1b4
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/platformio-core/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pl/platformio-core/package.nix b/pkgs/by-name/pl/platformio-core/package.nix
index f0afbb6b5642..9edb8ce9c8a3 100644
--- a/pkgs/by-name/pl/platformio-core/package.nix
+++ b/pkgs/by-name/pl/platformio-core/package.nix
@@ -79,6 +79,7 @@ buildPythonApplication rec {
     marshmallow
     pip
     pyelftools
+    pyparsing
     pyserial
     pyyaml
     requests
