From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pomerium-cli: 0.34.0 -> 0.34.1
Date: Sat, 21 Nov 2026 23:09:56 +0000
Message-ID: <591516.patch.b59744ba23e6@nixpkgs.nixlore.dev>
In-Reply-To: <591516@nixpkgs.nixlore.dev>
References: <591516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591516/commits/b59744ba23e64660ace9bcfcd86d333fb3323ca9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pomerium-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/pomerium-cli/package.nix b/pkgs/by-name/po/pomerium-cli/package.nix
index 51da888e15a3..1819efc9025a 100644
--- a/pkgs/by-name/po/pomerium-cli/package.nix
+++ b/pkgs/by-name/po/pomerium-cli/package.nix
@@ -14,16 +14,16 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "pomerium-cli";
-  version = "0.34.0";
+  version = "0.34.1";
 
   src = fetchFromGitHub {
     owner = "pomerium";
     repo = "cli";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-bJuYFfxQ+43ttoOaKWrb0u89/YrLbUG0+yf95yJZldA=";
+    sha256 = "sha256-5LSNsNT+4WYU8rfhMb9nrnWDFbhe3EcIuoLT+bpya9U=";
   };
 
-  vendorHash = "sha256-+CxTeSTb4KWEat7cai6uXvwgiyy7xbc+ykRPQse0L/k=";
+  vendorHash = "sha256-JRIvt4I5hIY4U0k8ZhBXYzzNDesszyRJYAjGeCRinjg=";
 
   subPackages = [
     "cmd/pomerium-cli"
