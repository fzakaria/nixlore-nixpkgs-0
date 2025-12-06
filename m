From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mitmproxy-macos: fix sourceProvenance
Date: Sat, 06 Dec 2025 18:48:10 +0000
Message-ID: <468492.patch.745c8ac60b4b@nixpkgs.nixlore.dev>
In-Reply-To: <468492@nixpkgs.nixlore.dev>
References: <468492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468492/commits/745c8ac60b4ba15c3eab7fa8a3cb4d11aa95f531
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mitmproxy-macos/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mitmproxy-macos/default.nix b/pkgs/development/python-modules/mitmproxy-macos/default.nix
index 551e0f9911b2..c1597ec6c2a7 100644
--- a/pkgs/development/python-modules/mitmproxy-macos/default.nix
+++ b/pkgs/development/python-modules/mitmproxy-macos/default.nix
@@ -30,6 +30,6 @@ buildPythonPackage rec {
     description = "MacOS Rust bits in mitmproxy";
     homepage = "https://github.com/mitmproxy/mitmproxy_rs/tree/main/mitmproxy-macos";
     platforms = lib.platforms.darwin;
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 }
