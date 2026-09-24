From: "0hlov3" <dev@schoenwald.aero>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omnictl: 1.12.1 -> 1.12.2 https://github.com/siderolabs/omni/releases/tag/v1.12.2 Changelog: other Signed-off-by: 0hlov3 <dev@schoenwald.aero>
Date: Thu, 24 Sep 2026 19:46:27 +0000
Message-ID: <566611.patch.a91b1c731102@nixpkgs.nixlore.dev>
In-Reply-To: <566611@nixpkgs.nixlore.dev>
References: <566611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566611/commits/a91b1c7311022d1e3be1e82d2e01079e64ae0e3c
X-GitHub-Login: 0hlov3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: 0hlov3 <dev@schoenwald.aero>
---
 pkgs/by-name/om/omnictl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omnictl/package.nix b/pkgs/by-name/om/omnictl/package.nix
index 74ff6c597b43..49186c9bfa63 100644
--- a/pkgs/by-name/om/omnictl/package.nix
+++ b/pkgs/by-name/om/omnictl/package.nix
@@ -8,16 +8,16 @@
 
 buildGo127Module rec {
   pname = "omnictl";
-  version = "1.12.1";
+  version = "1.12.2";
 
   src = fetchFromGitHub {
     owner = "siderolabs";
     repo = "omni";
     rev = "v${version}";
-    hash = "sha256-nERNdWZLCw/7o03MH7y+PpglA72Yf/llKvSJNQeLS1k=";
+    hash = "sha256-+91S+Hq0LiqdHDCssuLMUpmT6NFAdXBIJxhiDqBfIFs=";
   };
 
-  vendorHash = "sha256-2bHYQdNMZPNpw7DzYBSHU044dx9cWU95Cwf5zev4Aqg=";
+  vendorHash = "sha256-F8cLb1ZKVNC0lW9OINijLigErA7aglNroYAXxfEreLU=";
 
   ldflags = [
     "-s"
