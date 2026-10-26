From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mactop: 2.1.5 -> 2.1.6
Date: Mon, 26 Oct 2026 15:41:17 +0000
Message-ID: <579282.patch.580fce1e315d@nixpkgs.nixlore.dev>
In-Reply-To: <579282@nixpkgs.nixlore.dev>
References: <579282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579282/commits/580fce1e315d521ff9a5d47bb3f6d1735fcc1eee
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/metaspartan/mactop/releases/tag/v2.1.6

Upstream did not change go.mod or go.sum in this release, so vendorHash
stays the same.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ma/mactop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mactop/package.nix b/pkgs/by-name/ma/mactop/package.nix
index 8886e48b5d87..aed7e83bf08d 100644
--- a/pkgs/by-name/ma/mactop/package.nix
+++ b/pkgs/by-name/ma/mactop/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule rec {
   pname = "mactop";
-  version = "2.1.5";
+  version = "2.1.6";
 
   src = fetchFromGitHub {
     owner = "metaspartan";
     repo = "mactop";
     tag = "v${version}";
-    hash = "sha256-uIHqnHkqdQGZceruvHdXacS5vD2tgN1KPY4v6k7s5Vc=";
+    hash = "sha256-hFceT6ZHv8Iyhe3jqp1qTQRPPGeQmpGXN4cE6bs4P5E=";
   };
 
   vendorHash = "sha256-TF66wg8nyAb/kZ80XLaD7H39EehZQ896DS6Ce3+P8Lk=";
