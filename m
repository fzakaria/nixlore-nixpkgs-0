From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clive: 0.12.12 -> 0.12.13
Date: Sun, 05 Oct 2025 05:27:11 +0000
Message-ID: <448737.patch.5089c8563c5d@nixpkgs.nixlore.dev>
In-Reply-To: <448737@nixpkgs.nixlore.dev>
References: <448737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448737/commits/5089c8563c5d31266f9edfac8d092b65cfe26efa
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/koki-develop/clive/releases/tag/v0.12.13
Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/cl/clive/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clive/package.nix b/pkgs/by-name/cl/clive/package.nix
index b91308d2e0f0..a228d94c5b1c 100644
--- a/pkgs/by-name/cl/clive/package.nix
+++ b/pkgs/by-name/cl/clive/package.nix
@@ -11,16 +11,16 @@
 }:
 buildGoModule rec {
   pname = "clive";
-  version = "0.12.12";
+  version = "0.12.13";
 
   src = fetchFromGitHub {
     owner = "koki-develop";
     repo = "clive";
     tag = "v${version}";
-    hash = "sha256-gycxHlNbwPLpR/ATxAsQ68Fetp/hptOUsRc+D3P7x1k=";
+    hash = "sha256-uFUc/ujfpkhnW3h2smtC9xqZAp2WBCkENyUHxHkjdDM=";
   };
 
-  vendorHash = "sha256-S2MR3eDfAiEz7boUetdPmOf0rQe7QrV6yO1RfMAEj4o=";
+  vendorHash = "sha256-X8FDF7PhAxRjwH9ERQitILeRoU2Nmqw3uF8PhVu5KGI=";
   subPackages = [ "." ];
   buildInputs = [ ttyd ];
   nativeBuildInputs = [
