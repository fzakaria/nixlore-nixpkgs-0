From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.fireworks-ai: remove duplicate dependencies
Date: Sun, 02 Nov 2025 17:52:14 +0000
Message-ID: <457862.patch.6412660fe1be@nixpkgs.nixlore.dev>
In-Reply-To: <457862@nixpkgs.nixlore.dev>
References: <457862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457862/commits/6412660fe1beac9e1a067a9f80298908438662c6
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fireworks-ai/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/fireworks-ai/default.nix b/pkgs/development/python-modules/fireworks-ai/default.nix
index 7006fbfddf3f..1610d26d215a 100644
--- a/pkgs/development/python-modules/fireworks-ai/default.nix
+++ b/pkgs/development/python-modules/fireworks-ai/default.nix
@@ -115,16 +115,12 @@ buildPythonPackage rec {
     httpx
     httpx
     httpx-sse
-    httpx-sse
-    httpx-ws
     httpx-ws
     mmh3
     openai
     pillow
-    pillow
     protobuf
     pydantic
-    pydantic
     python-dateutil
     rich
     typing-extensions
