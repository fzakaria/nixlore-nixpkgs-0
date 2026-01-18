From: "Alexander Makarov" <i@kremovtort.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: 1.1.23 -> 1.1.25
Date: Sun, 18 Jan 2026 18:12:27 +0000
Message-ID: <481380.patch.2602a4a36149@nixpkgs.nixlore.dev>
In-Reply-To: <481380@nixpkgs.nixlore.dev>
References: <481380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481380/commits/2602a4a361491632f4b14578eb1acb0b9662f028
X-GitHub-Login: kremovtort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 0ead4f13d7c4..b62877f6a9ad 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -14,7 +14,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "1.1.23";
+  version = "1.1.25";
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "opencode";
