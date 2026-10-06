From: "svistoi" <svistoi@zohomailcloud.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scrutiny-collector: 0.9.4 -> 0.9.5
Date: Tue, 06 Oct 2026 02:08:30 +0000
Message-ID: <570708.patch.ce61f787e141@nixpkgs.nixlore.dev>
In-Reply-To: <570708@nixpkgs.nixlore.dev>
References: <570708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570708/commits/ce61f787e1414d1a8df179f51ce1fdb60715b004
X-GitHub-Login: svistoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scrutiny-collector/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scrutiny-collector/package.nix b/pkgs/by-name/sc/scrutiny-collector/package.nix
index 8fb0f3625ea1..f0dc6c55ac21 100644
--- a/pkgs/by-name/sc/scrutiny-collector/package.nix
+++ b/pkgs/by-name/sc/scrutiny-collector/package.nix
@@ -9,14 +9,14 @@
 }:
 
 buildGoModule (finalAttrs: {
-  version = "0.9.4";
+  version = "0.9.5";
   pname = "scrutiny-collector";
 
   src = fetchFromGitHub {
     owner = "AnalogJ";
     repo = "scrutiny";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hdCBkF7LZ8S0ZP3qR8A3QvyFpaoXo9Yx2Jt6K4updCQ=";
+    hash = "sha256-WhValn6Wn36aSJq9WTO7lMhLfRos0R0T80364LADQEo=";
   };
 
   subPackages = "collector/cmd/collector-metrics";
